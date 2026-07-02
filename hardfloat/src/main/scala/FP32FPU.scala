package hardfloat

import chisel3._
import chisel3.util._

object FP32FPUOpcodes {
    def add     = 0.U(3.W)
    def sub     = 1.U(3.W)
    def mul     = 2.U(3.W)
    def fma     = 3.U(3.W)
    def i2f     = 4.U(3.W)
    def f2i     = 5.U(3.W)
    def compare = 6.U(3.W)
}

class FP32Add extends Module {
    val a = IO(Input(UInt(32.W)))
    val b = IO(Input(UInt(32.W)))
    val roundingMode = IO(Input(UInt(3.W)))
    val detectTininess = IO(Input(UInt(1.W)))
    val out = IO(Output(UInt(32.W)))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val addRecFN = Module(new AddRecFN(8, 24))
    addRecFN.io.subOp := false.B
    addRecFN.io.a := recFNFromFN(8, 24, a)
    addRecFN.io.b := recFNFromFN(8, 24, b)
    addRecFN.io.roundingMode := roundingMode
    addRecFN.io.detectTininess := detectTininess

    out := fNFromRecFN(8, 24, addRecFN.io.out)
    exceptionFlags := addRecFN.io.exceptionFlags
}

class FP32Sub extends Module {
    val a = IO(Input(UInt(32.W)))
    val b = IO(Input(UInt(32.W)))
    val roundingMode = IO(Input(UInt(3.W)))
    val detectTininess = IO(Input(UInt(1.W)))
    val out = IO(Output(UInt(32.W)))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val addRecFN = Module(new AddRecFN(8, 24))
    addRecFN.io.subOp := true.B
    addRecFN.io.a := recFNFromFN(8, 24, a)
    addRecFN.io.b := recFNFromFN(8, 24, b)
    addRecFN.io.roundingMode := roundingMode
    addRecFN.io.detectTininess := detectTininess

    out := fNFromRecFN(8, 24, addRecFN.io.out)
    exceptionFlags := addRecFN.io.exceptionFlags
}

class FP32Mul extends Module {
    val a = IO(Input(UInt(32.W)))
    val b = IO(Input(UInt(32.W)))
    val roundingMode = IO(Input(UInt(3.W)))
    val detectTininess = IO(Input(UInt(1.W)))
    val out = IO(Output(UInt(32.W)))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val mulRecFN = Module(new MulRecFN(8, 24))
    mulRecFN.io.a := recFNFromFN(8, 24, a)
    mulRecFN.io.b := recFNFromFN(8, 24, b)
    mulRecFN.io.roundingMode := roundingMode
    mulRecFN.io.detectTininess := detectTininess

    out := fNFromRecFN(8, 24, mulRecFN.io.out)
    exceptionFlags := mulRecFN.io.exceptionFlags
}

class FP32FMA extends Module {
    val a = IO(Input(UInt(32.W)))
    val b = IO(Input(UInt(32.W)))
    val c = IO(Input(UInt(32.W)))
    val roundingMode = IO(Input(UInt(3.W)))
    val detectTininess = IO(Input(UInt(1.W)))
    val out = IO(Output(UInt(32.W)))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val mulAddRecFN = Module(new MulAddRecFN(8, 24))
    mulAddRecFN.io.op := 0.U
    mulAddRecFN.io.a := recFNFromFN(8, 24, a)
    mulAddRecFN.io.b := recFNFromFN(8, 24, b)
    mulAddRecFN.io.c := recFNFromFN(8, 24, c)
    mulAddRecFN.io.roundingMode := roundingMode
    mulAddRecFN.io.detectTininess := detectTininess

    out := fNFromRecFN(8, 24, mulAddRecFN.io.out)
    exceptionFlags := mulAddRecFN.io.exceptionFlags
}

class FP32I2F extends Module {
    val intIn = IO(Input(UInt(32.W)))
    val roundingMode = IO(Input(UInt(3.W)))
    val detectTininess = IO(Input(UInt(1.W)))
    val out = IO(Output(UInt(32.W)))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val inToRecFN = Module(new INToRecFN(32, 8, 24))
    inToRecFN.io.signedIn := true.B
    inToRecFN.io.in := intIn
    inToRecFN.io.roundingMode := roundingMode
    inToRecFN.io.detectTininess := detectTininess

    out := fNFromRecFN(8, 24, inToRecFN.io.out)
    exceptionFlags := inToRecFN.io.exceptionFlags
}

class FP32F2I extends Module {
    val in = IO(Input(UInt(32.W)))
    val roundingMode = IO(Input(UInt(3.W)))
    val intOut = IO(Output(UInt(32.W)))
    val intExceptionFlags = IO(Output(UInt(3.W)))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val recFNToIN = Module(new RecFNToIN(8, 24, 32))
    recFNToIN.io.in := recFNFromFN(8, 24, in)
    recFNToIN.io.roundingMode := roundingMode
    recFNToIN.io.signedOut := true.B

    intOut := recFNToIN.io.out
    intExceptionFlags := recFNToIN.io.intExceptionFlags
    exceptionFlags := Cat(recFNToIN.io.intExceptionFlags(2, 1).orR, 0.U(3.W), recFNToIN.io.intExceptionFlags(0))
}

class FP32Compare extends Module {
    val a = IO(Input(UInt(32.W)))
    val b = IO(Input(UInt(32.W)))
    val signaling = IO(Input(Bool()))
    val lt = IO(Output(Bool()))
    val eq = IO(Output(Bool()))
    val gt = IO(Output(Bool()))
    val exceptionFlags = IO(Output(UInt(5.W)))

    private val compareRecFN = Module(new CompareRecFN(8, 24))
    compareRecFN.io.a := recFNFromFN(8, 24, a)
    compareRecFN.io.b := recFNFromFN(8, 24, b)
    compareRecFN.io.signaling := signaling

    lt := compareRecFN.io.lt
    eq := compareRecFN.io.eq
    gt := compareRecFN.io.gt
    exceptionFlags := compareRecFN.io.exceptionFlags
}

class FP32FPU extends Module {
    val req_valid = IO(Input(Bool()))
    val resp_ready = IO(Input(Bool()))
    val req_op = IO(Input(UInt(3.W)))
    val req_a = IO(Input(UInt(32.W)))
    val req_b = IO(Input(UInt(32.W)))
    val req_c = IO(Input(UInt(32.W)))
    val req_int_in = IO(Input(UInt(32.W)))
    val req_roundingMode = IO(Input(UInt(3.W)))
    val req_detectTininess = IO(Input(UInt(1.W)))
    val req_cmp_signaling = IO(Input(Bool()))

    val req_ready = IO(Output(Bool()))
    val resp_valid = IO(Output(Bool()))
    val resp_op = IO(Output(UInt(3.W)))
    val resp_fp_out = IO(Output(UInt(32.W)))
    val resp_int_out = IO(Output(UInt(32.W)))
    val resp_cmp_lt = IO(Output(Bool()))
    val resp_cmp_eq = IO(Output(Bool()))
    val resp_cmp_gt = IO(Output(Bool()))
    val resp_exceptionFlags = IO(Output(UInt(5.W)))
    val resp_intExceptionFlags = IO(Output(UInt(3.W)))

    private val add = Module(new FP32Add)
    private val sub = Module(new FP32Sub)
    private val mul = Module(new FP32Mul)
    private val fma = Module(new FP32FMA)
    private val i2f = Module(new FP32I2F)
    private val f2i = Module(new FP32F2I)
    private val compare = Module(new FP32Compare)

    add.a := req_a
    add.b := req_b
    add.roundingMode := req_roundingMode
    add.detectTininess := req_detectTininess

    sub.a := req_a
    sub.b := req_b
    sub.roundingMode := req_roundingMode
    sub.detectTininess := req_detectTininess

    mul.a := req_a
    mul.b := req_b
    mul.roundingMode := req_roundingMode
    mul.detectTininess := req_detectTininess

    fma.a := req_a
    fma.b := req_b
    fma.c := req_c
    fma.roundingMode := req_roundingMode
    fma.detectTininess := req_detectTininess

    i2f.intIn := req_int_in
    i2f.roundingMode := req_roundingMode
    i2f.detectTininess := req_detectTininess

    f2i.in := req_a
    f2i.roundingMode := req_roundingMode

    compare.a := req_a
    compare.b := req_b
    compare.signaling := req_cmp_signaling

    private val respValidReg = RegInit(false.B)
    private val respOpReg = RegInit(0.U(3.W))
    private val respFpOutReg = RegInit(0.U(32.W))
    private val respIntOutReg = RegInit(0.U(32.W))
    private val respCmpLtReg = RegInit(false.B)
    private val respCmpEqReg = RegInit(false.B)
    private val respCmpGtReg = RegInit(false.B)
    private val respExceptionFlagsReg = RegInit(0.U(5.W))
    private val respIntExceptionFlagsReg = RegInit(0.U(3.W))

    req_ready := !respValidReg || resp_ready
    private val reqFire = req_valid && req_ready

    private val selectedFpOut = WireDefault(0.U(32.W))
    private val selectedIntOut = WireDefault(0.U(32.W))
    private val selectedCmpLt = WireDefault(false.B)
    private val selectedCmpEq = WireDefault(false.B)
    private val selectedCmpGt = WireDefault(false.B)
    private val selectedExceptionFlags = WireDefault(0.U(5.W))
    private val selectedIntExceptionFlags = WireDefault(0.U(3.W))

    switch(req_op) {
        is(FP32FPUOpcodes.add) {
            selectedFpOut := add.out
            selectedExceptionFlags := add.exceptionFlags
        }
        is(FP32FPUOpcodes.sub) {
            selectedFpOut := sub.out
            selectedExceptionFlags := sub.exceptionFlags
        }
        is(FP32FPUOpcodes.mul) {
            selectedFpOut := mul.out
            selectedExceptionFlags := mul.exceptionFlags
        }
        is(FP32FPUOpcodes.fma) {
            selectedFpOut := fma.out
            selectedExceptionFlags := fma.exceptionFlags
        }
        is(FP32FPUOpcodes.i2f) {
            selectedFpOut := i2f.out
            selectedExceptionFlags := i2f.exceptionFlags
        }
        is(FP32FPUOpcodes.f2i) {
            selectedIntOut := f2i.intOut
            selectedExceptionFlags := f2i.exceptionFlags
            selectedIntExceptionFlags := f2i.intExceptionFlags
        }
        is(FP32FPUOpcodes.compare) {
            selectedCmpLt := compare.lt
            selectedCmpEq := compare.eq
            selectedCmpGt := compare.gt
            selectedExceptionFlags := compare.exceptionFlags
        }
    }

    when(reqFire) {
        respValidReg := true.B
        respOpReg := req_op
        respFpOutReg := selectedFpOut
        respIntOutReg := selectedIntOut
        respCmpLtReg := selectedCmpLt
        respCmpEqReg := selectedCmpEq
        respCmpGtReg := selectedCmpGt
        respExceptionFlagsReg := selectedExceptionFlags
        respIntExceptionFlagsReg := selectedIntExceptionFlags
    }.elsewhen(resp_ready) {
        respValidReg := false.B
    }

    resp_valid := respValidReg
    resp_op := respOpReg
    resp_fp_out := respFpOutReg
    resp_int_out := respIntOutReg
    resp_cmp_lt := respCmpLtReg
    resp_cmp_eq := respCmpEqReg
    resp_cmp_gt := respCmpGtReg
    resp_exceptionFlags := respExceptionFlagsReg
    resp_intExceptionFlags := respIntExceptionFlagsReg
}
