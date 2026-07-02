#include "VFP32FPU.h"
#include "verilated.h"

#include <cinttypes>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <string>

namespace {

enum class Op {
    Add,
    Sub,
    Mul,
    Fma,
    I2F,
    F2I,
    Lt,
    Eq,
    Gt,
};

struct Expected {
    uint32_t fp = 0;
    uint32_t integer = 0;
    bool lt = false;
    bool eq = false;
    bool gt = false;
    uint32_t exceptionFlags = 0;
};

uint32_t parseHex(const std::string& value) {
    return static_cast<uint32_t>(std::strtoull(value.c_str(), nullptr, 16));
}

bool nextHex(uint32_t& value) {
    std::string token;
    if (!(std::cin >> token)) {
        return false;
    }
    value = parseHex(token);
    return true;
}

Op parseOp(const char* value) {
    if (std::strcmp(value, "add") == 0) return Op::Add;
    if (std::strcmp(value, "sub") == 0) return Op::Sub;
    if (std::strcmp(value, "mul") == 0) return Op::Mul;
    if (std::strcmp(value, "fma") == 0) return Op::Fma;
    if (std::strcmp(value, "i2f") == 0) return Op::I2F;
    if (std::strcmp(value, "f2i") == 0) return Op::F2I;
    if (std::strcmp(value, "lt") == 0) return Op::Lt;
    if (std::strcmp(value, "eq") == 0) return Op::Eq;
    if (std::strcmp(value, "gt") == 0) return Op::Gt;
    std::fprintf(stderr, "unknown op: %s\n", value);
    std::exit(2);
}

uint32_t opcode(Op op) {
    switch (op) {
    case Op::Add: return 0;
    case Op::Sub: return 1;
    case Op::Mul: return 2;
    case Op::Fma: return 3;
    case Op::I2F: return 4;
    case Op::F2I: return 5;
    case Op::Lt:
    case Op::Eq:
    case Op::Gt:
        return 6;
    }
    return 7;
}

void evalLow(VFP32FPU& dut) {
    dut.clock = 0;
    dut.eval();
}

void tick(VFP32FPU& dut) {
    evalLow(dut);
    dut.clock = 1;
    dut.eval();
    evalLow(dut);
}

void reset(VFP32FPU& dut) {
    dut.req_valid = 0;
    dut.resp_ready = 1;
    dut.req_op = 0;
    dut.req_a = 0;
    dut.req_b = 0;
    dut.req_c = 0;
    dut.req_int_in = 0;
    dut.req_roundingMode = 0;
    dut.req_detectTininess = 1;
    dut.req_cmp_signaling = 0;
    dut.reset = 1;
    for (int i = 0; i < 5; ++i) {
        tick(dut);
    }
    dut.reset = 0;
    tick(dut);
}

bool readCase(Op op, VFP32FPU& dut, Expected& expected) {
    uint32_t a = 0;
    uint32_t b = 0;
    uint32_t c = 0;
    uint32_t out = 0;
    uint32_t flags = 0;

    switch (op) {
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
        if (!nextHex(a)) return false;
        if (!nextHex(b)) return false;
        if (!nextHex(out)) return false;
        if (!nextHex(flags)) return false;
        dut.req_a = a;
        dut.req_b = b;
        expected.fp = out;
        expected.exceptionFlags = flags;
        return true;
    case Op::Fma:
        if (!nextHex(a)) return false;
        if (!nextHex(b)) return false;
        if (!nextHex(c)) return false;
        if (!nextHex(out)) return false;
        if (!nextHex(flags)) return false;
        dut.req_a = a;
        dut.req_b = b;
        dut.req_c = c;
        expected.fp = out;
        expected.exceptionFlags = flags;
        return true;
    case Op::I2F:
        if (!nextHex(a)) return false;
        if (!nextHex(out)) return false;
        if (!nextHex(flags)) return false;
        dut.req_int_in = a;
        expected.fp = out;
        expected.exceptionFlags = flags;
        return true;
    case Op::F2I:
        if (!nextHex(a)) return false;
        if (!nextHex(out)) return false;
        if (!nextHex(flags)) return false;
        dut.req_a = a;
        expected.integer = out;
        expected.exceptionFlags = flags;
        return true;
    case Op::Lt:
    case Op::Eq:
        if (!nextHex(a)) return false;
        if (!nextHex(b)) return false;
        if (!nextHex(out)) return false;
        if (!nextHex(flags)) return false;
        dut.req_a = a;
        dut.req_b = b;
        expected.lt = out != 0;
        expected.eq = out != 0;
        expected.exceptionFlags = flags;
        return true;
    case Op::Gt:
        if (!nextHex(a)) return false;
        if (!nextHex(b)) return false;
        if (!nextHex(out)) return false;
        if (!nextHex(flags)) return false;
        dut.req_a = b;
        dut.req_b = a;
        expected.gt = out != 0;
        expected.exceptionFlags = flags;
        return true;
    }
    return false;
}

bool checkCase(Op op, const VFP32FPU& dut, const Expected& expected) {
    if (!dut.resp_valid) {
        return false;
    }

    switch (op) {
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
    case Op::Fma:
    case Op::I2F:
        return dut.resp_fp_out == expected.fp &&
               dut.resp_exceptionFlags == expected.exceptionFlags;
    case Op::F2I: {
        const bool expectedInvalidOrOverflow = (expected.exceptionFlags & 0x10) != 0;
        const bool actualInvalidOrOverflow =
            ((dut.resp_intExceptionFlags >> 2) & 1) ||
            ((dut.resp_intExceptionFlags >> 1) & 1);
        const bool expectedInexact = (expected.exceptionFlags & 0x1) != 0;
        const bool actualInexact = (dut.resp_intExceptionFlags & 1) != 0;
        return dut.resp_int_out == expected.integer &&
               dut.resp_exceptionFlags == expected.exceptionFlags &&
               actualInvalidOrOverflow == expectedInvalidOrOverflow &&
               actualInexact == expectedInexact;
    }
    case Op::Lt:
        return static_cast<bool>(dut.resp_cmp_lt) == expected.lt &&
               dut.resp_exceptionFlags == expected.exceptionFlags;
    case Op::Eq:
        return static_cast<bool>(dut.resp_cmp_eq) == expected.eq &&
               dut.resp_exceptionFlags == expected.exceptionFlags;
    case Op::Gt:
        return static_cast<bool>(dut.resp_cmp_gt) == expected.gt &&
               dut.resp_exceptionFlags == expected.exceptionFlags;
    }
    return false;
}

void printMismatch(
    size_t index,
    Op op,
    const VFP32FPU& dut,
    const Expected& expected) {
    std::printf("[%07zu] mismatch\n", index);
    std::printf("  resp_valid=%u resp_op=%u\n",
        static_cast<unsigned>(dut.resp_valid),
        static_cast<unsigned>(dut.resp_op));
    std::printf("  fp_out=%08x expected=%08x\n",
        static_cast<unsigned>(dut.resp_fp_out),
        static_cast<unsigned>(expected.fp));
    std::printf("  int_out=%08x expected=%08x\n",
        static_cast<unsigned>(dut.resp_int_out),
        static_cast<unsigned>(expected.integer));
    std::printf("  cmp lt/eq/gt=%u/%u/%u expected=%u/%u/%u\n",
        static_cast<unsigned>(dut.resp_cmp_lt),
        static_cast<unsigned>(dut.resp_cmp_eq),
        static_cast<unsigned>(dut.resp_cmp_gt),
        static_cast<unsigned>(expected.lt),
        static_cast<unsigned>(expected.eq),
        static_cast<unsigned>(expected.gt));
    std::printf("  flags=%02x expected=%02x intFlags=%x\n",
        static_cast<unsigned>(dut.resp_exceptionFlags),
        static_cast<unsigned>(expected.exceptionFlags),
        static_cast<unsigned>(dut.resp_intExceptionFlags));
}

} // namespace

int main(int argc, char** argv) {
    if (argc < 4) {
        std::fprintf(stderr, "usage: %s <op> <rounding-mode> <tininess-detection>\n", argv[0]);
        return 2;
    }

    const Op op = parseOp(argv[1]);
    const uint32_t roundingMode = parseHex(argv[2]);
    const uint32_t detectTininess = parseHex(argv[3]);

    VFP32FPU dut;
    reset(dut);

    size_t count = 0;
    size_t errors = 0;

    for (;;) {
        Expected expected;
        dut.req_valid = 0;
        dut.req_op = opcode(op);
        dut.req_roundingMode = roundingMode;
        dut.req_detectTininess = detectTininess & 1;
        dut.req_cmp_signaling = (op == Op::Lt || op == Op::Gt) ? 1 : 0;
        dut.resp_ready = 1;
        dut.req_a = 0;
        dut.req_b = 0;
        dut.req_c = 0;
        dut.req_int_in = 0;

        if (!readCase(op, dut, expected)) {
            std::printf("Ran %zu tests.\n", count);
            if (errors == 0) {
                std::puts("No errors found.");
            }
            break;
        }

        if (!dut.req_ready) {
            std::fprintf(stderr, "DUT not ready before request %zu\n", count);
            return 1;
        }

        dut.req_valid = 1;
        tick(dut);
        dut.req_valid = 0;

        if ((count % 10000 == 0) && count) {
            std::printf("Ran %zu tests.\n", count);
        }

        if (!checkCase(op, dut, expected)) {
            ++errors;
            printMismatch(count, op, dut, expected);
            if (errors == 20) {
                std::printf("Reached %zu errors. Aborting.\n", errors);
                return 1;
            }
        }

        tick(dut);
        ++count;
    }

    return errors == 0 ? 0 : 1;
}
