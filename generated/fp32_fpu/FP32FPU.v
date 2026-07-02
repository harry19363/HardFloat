module FP32FPU(
  input         clock,
  input         reset,
  input         req_valid,
  input         resp_ready,
  input  [2:0]  req_op,
  input  [31:0] req_a,
  input  [31:0] req_b,
  input  [31:0] req_c,
  input  [31:0] req_int_in,
  input  [2:0]  req_roundingMode,
  input         req_detectTininess,
  input         req_cmp_signaling,
  output        req_ready,
  output        resp_valid,
  output [2:0]  resp_op,
  output [31:0] resp_fp_out,
  output [31:0] resp_int_out,
  output        resp_cmp_lt,
  output        resp_cmp_eq,
  output        resp_cmp_gt,
  output [4:0]  resp_exceptionFlags,
  output [2:0]  resp_intExceptionFlags
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_8;
`endif // RANDOMIZE_REG_INIT
  wire [31:0] add_a; // @[FP32FPU.scala 170:29]
  wire [31:0] add_b; // @[FP32FPU.scala 170:29]
  wire [2:0] add_roundingMode; // @[FP32FPU.scala 170:29]
  wire  add_detectTininess; // @[FP32FPU.scala 170:29]
  wire [31:0] add_out; // @[FP32FPU.scala 170:29]
  wire [4:0] add_exceptionFlags; // @[FP32FPU.scala 170:29]
  wire [31:0] sub_a; // @[FP32FPU.scala 171:29]
  wire [31:0] sub_b; // @[FP32FPU.scala 171:29]
  wire [2:0] sub_roundingMode; // @[FP32FPU.scala 171:29]
  wire  sub_detectTininess; // @[FP32FPU.scala 171:29]
  wire [31:0] sub_out; // @[FP32FPU.scala 171:29]
  wire [4:0] sub_exceptionFlags; // @[FP32FPU.scala 171:29]
  wire [31:0] mul_a; // @[FP32FPU.scala 172:29]
  wire [31:0] mul_b; // @[FP32FPU.scala 172:29]
  wire [2:0] mul_roundingMode; // @[FP32FPU.scala 172:29]
  wire  mul_detectTininess; // @[FP32FPU.scala 172:29]
  wire [31:0] mul_out; // @[FP32FPU.scala 172:29]
  wire [4:0] mul_exceptionFlags; // @[FP32FPU.scala 172:29]
  wire [31:0] fma_a; // @[FP32FPU.scala 173:29]
  wire [31:0] fma_b; // @[FP32FPU.scala 173:29]
  wire [31:0] fma_c; // @[FP32FPU.scala 173:29]
  wire [2:0] fma_roundingMode; // @[FP32FPU.scala 173:29]
  wire  fma_detectTininess; // @[FP32FPU.scala 173:29]
  wire [31:0] fma_out; // @[FP32FPU.scala 173:29]
  wire [4:0] fma_exceptionFlags; // @[FP32FPU.scala 173:29]
  wire [31:0] i2f_intIn; // @[FP32FPU.scala 174:29]
  wire [2:0] i2f_roundingMode; // @[FP32FPU.scala 174:29]
  wire [31:0] i2f_out; // @[FP32FPU.scala 174:29]
  wire [4:0] i2f_exceptionFlags; // @[FP32FPU.scala 174:29]
  wire [31:0] f2i_in; // @[FP32FPU.scala 175:29]
  wire [2:0] f2i_roundingMode; // @[FP32FPU.scala 175:29]
  wire [31:0] f2i_intOut; // @[FP32FPU.scala 175:29]
  wire [2:0] f2i_intExceptionFlags; // @[FP32FPU.scala 175:29]
  wire [4:0] f2i_exceptionFlags; // @[FP32FPU.scala 175:29]
  wire [31:0] compare_a; // @[FP32FPU.scala 176:33]
  wire [31:0] compare_b; // @[FP32FPU.scala 176:33]
  wire  compare_signaling; // @[FP32FPU.scala 176:33]
  wire  compare_lt; // @[FP32FPU.scala 176:33]
  wire  compare_eq; // @[FP32FPU.scala 176:33]
  wire  compare_gt; // @[FP32FPU.scala 176:33]
  wire [4:0] compare_exceptionFlags; // @[FP32FPU.scala 176:33]
  reg  respValidReg; // @[FP32FPU.scala 210:39]
  reg [2:0] respOpReg; // @[FP32FPU.scala 211:36]
  reg [31:0] respFpOutReg; // @[FP32FPU.scala 212:39]
  reg [31:0] respIntOutReg; // @[FP32FPU.scala 213:40]
  reg  respCmpLtReg; // @[FP32FPU.scala 214:39]
  reg  respCmpEqReg; // @[FP32FPU.scala 215:39]
  reg  respCmpGtReg; // @[FP32FPU.scala 216:39]
  reg [4:0] respExceptionFlagsReg; // @[FP32FPU.scala 217:48]
  reg [2:0] respIntExceptionFlagsReg; // @[FP32FPU.scala 218:51]
  wire  reqFire = req_valid & req_ready; // @[FP32FPU.scala 221:37]
  wire  _GEN_0 = 3'h6 == req_op & compare_lt; // @[FP32FPU.scala 231:20 258:27 225:44]
  wire  _GEN_1 = 3'h6 == req_op & compare_eq; // @[FP32FPU.scala 231:20 259:27 226:44]
  wire  _GEN_2 = 3'h6 == req_op & compare_gt; // @[FP32FPU.scala 231:20 260:27 227:44]
  wire [4:0] _GEN_3 = 3'h6 == req_op ? compare_exceptionFlags : 5'h0; // @[FP32FPU.scala 231:20 261:36 228:53]
  wire [31:0] _GEN_4 = 3'h5 == req_op ? f2i_intOut : 32'h0; // @[FP32FPU.scala 231:20 253:28 224:45]
  wire [4:0] _GEN_5 = 3'h5 == req_op ? f2i_exceptionFlags : _GEN_3; // @[FP32FPU.scala 231:20 254:36]
  wire [2:0] _GEN_6 = 3'h5 == req_op ? f2i_intExceptionFlags : 3'h0; // @[FP32FPU.scala 231:20 255:39 229:56]
  wire  _GEN_7 = 3'h5 == req_op ? 1'h0 : _GEN_0; // @[FP32FPU.scala 231:20 225:44]
  wire  _GEN_8 = 3'h5 == req_op ? 1'h0 : _GEN_1; // @[FP32FPU.scala 231:20 226:44]
  wire  _GEN_9 = 3'h5 == req_op ? 1'h0 : _GEN_2; // @[FP32FPU.scala 231:20 227:44]
  wire [31:0] _GEN_10 = 3'h4 == req_op ? i2f_out : 32'h0; // @[FP32FPU.scala 231:20 249:27 223:44]
  wire [4:0] _GEN_11 = 3'h4 == req_op ? i2f_exceptionFlags : _GEN_5; // @[FP32FPU.scala 231:20 250:36]
  wire [31:0] _GEN_12 = 3'h4 == req_op ? 32'h0 : _GEN_4; // @[FP32FPU.scala 231:20 224:45]
  wire [2:0] _GEN_13 = 3'h4 == req_op ? 3'h0 : _GEN_6; // @[FP32FPU.scala 231:20 229:56]
  wire  _GEN_14 = 3'h4 == req_op ? 1'h0 : _GEN_7; // @[FP32FPU.scala 231:20 225:44]
  wire  _GEN_15 = 3'h4 == req_op ? 1'h0 : _GEN_8; // @[FP32FPU.scala 231:20 226:44]
  wire  _GEN_16 = 3'h4 == req_op ? 1'h0 : _GEN_9; // @[FP32FPU.scala 231:20 227:44]
  wire [31:0] _GEN_17 = 3'h3 == req_op ? fma_out : _GEN_10; // @[FP32FPU.scala 231:20 245:27]
  wire [4:0] _GEN_18 = 3'h3 == req_op ? fma_exceptionFlags : _GEN_11; // @[FP32FPU.scala 231:20 246:36]
  wire [31:0] _GEN_19 = 3'h3 == req_op ? 32'h0 : _GEN_12; // @[FP32FPU.scala 231:20 224:45]
  wire [2:0] _GEN_20 = 3'h3 == req_op ? 3'h0 : _GEN_13; // @[FP32FPU.scala 231:20 229:56]
  wire  _GEN_21 = 3'h3 == req_op ? 1'h0 : _GEN_14; // @[FP32FPU.scala 231:20 225:44]
  wire  _GEN_22 = 3'h3 == req_op ? 1'h0 : _GEN_15; // @[FP32FPU.scala 231:20 226:44]
  wire  _GEN_23 = 3'h3 == req_op ? 1'h0 : _GEN_16; // @[FP32FPU.scala 231:20 227:44]
  wire [31:0] _GEN_24 = 3'h2 == req_op ? mul_out : _GEN_17; // @[FP32FPU.scala 231:20 241:27]
  wire [4:0] _GEN_25 = 3'h2 == req_op ? mul_exceptionFlags : _GEN_18; // @[FP32FPU.scala 231:20 242:36]
  wire [31:0] _GEN_26 = 3'h2 == req_op ? 32'h0 : _GEN_19; // @[FP32FPU.scala 231:20 224:45]
  wire [2:0] _GEN_27 = 3'h2 == req_op ? 3'h0 : _GEN_20; // @[FP32FPU.scala 231:20 229:56]
  wire  _GEN_28 = 3'h2 == req_op ? 1'h0 : _GEN_21; // @[FP32FPU.scala 231:20 225:44]
  wire  _GEN_29 = 3'h2 == req_op ? 1'h0 : _GEN_22; // @[FP32FPU.scala 231:20 226:44]
  wire  _GEN_30 = 3'h2 == req_op ? 1'h0 : _GEN_23; // @[FP32FPU.scala 231:20 227:44]
  wire  _GEN_45 = resp_ready ? 1'h0 : respValidReg; // @[FP32FPU.scala 275:28 276:22 210:39]
  wire  _GEN_46 = reqFire | _GEN_45; // @[FP32FPU.scala 265:19 266:22]
  FP32Add add ( // @[FP32FPU.scala 170:29]
    .a(add_a),
    .b(add_b),
    .roundingMode(add_roundingMode),
    .detectTininess(add_detectTininess),
    .out(add_out),
    .exceptionFlags(add_exceptionFlags)
  );
  FP32Sub sub ( // @[FP32FPU.scala 171:29]
    .a(sub_a),
    .b(sub_b),
    .roundingMode(sub_roundingMode),
    .detectTininess(sub_detectTininess),
    .out(sub_out),
    .exceptionFlags(sub_exceptionFlags)
  );
  FP32Mul mul ( // @[FP32FPU.scala 172:29]
    .a(mul_a),
    .b(mul_b),
    .roundingMode(mul_roundingMode),
    .detectTininess(mul_detectTininess),
    .out(mul_out),
    .exceptionFlags(mul_exceptionFlags)
  );
  FP32FMA fma ( // @[FP32FPU.scala 173:29]
    .a(fma_a),
    .b(fma_b),
    .c(fma_c),
    .roundingMode(fma_roundingMode),
    .detectTininess(fma_detectTininess),
    .out(fma_out),
    .exceptionFlags(fma_exceptionFlags)
  );
  FP32I2F i2f ( // @[FP32FPU.scala 174:29]
    .intIn(i2f_intIn),
    .roundingMode(i2f_roundingMode),
    .out(i2f_out),
    .exceptionFlags(i2f_exceptionFlags)
  );
  FP32F2I f2i ( // @[FP32FPU.scala 175:29]
    .in(f2i_in),
    .roundingMode(f2i_roundingMode),
    .intOut(f2i_intOut),
    .intExceptionFlags(f2i_intExceptionFlags),
    .exceptionFlags(f2i_exceptionFlags)
  );
  FP32Compare compare ( // @[FP32FPU.scala 176:33]
    .a(compare_a),
    .b(compare_b),
    .signaling(compare_signaling),
    .lt(compare_lt),
    .eq(compare_eq),
    .gt(compare_gt),
    .exceptionFlags(compare_exceptionFlags)
  );
  assign req_ready = ~respValidReg | resp_ready; // @[FP32FPU.scala 220:32]
  assign resp_valid = respValidReg; // @[FP32FPU.scala 279:16]
  assign resp_op = respOpReg; // @[FP32FPU.scala 280:13]
  assign resp_fp_out = respFpOutReg; // @[FP32FPU.scala 281:17]
  assign resp_int_out = respIntOutReg; // @[FP32FPU.scala 282:18]
  assign resp_cmp_lt = respCmpLtReg; // @[FP32FPU.scala 283:17]
  assign resp_cmp_eq = respCmpEqReg; // @[FP32FPU.scala 284:17]
  assign resp_cmp_gt = respCmpGtReg; // @[FP32FPU.scala 285:17]
  assign resp_exceptionFlags = respExceptionFlagsReg; // @[FP32FPU.scala 286:25]
  assign resp_intExceptionFlags = respIntExceptionFlagsReg; // @[FP32FPU.scala 287:28]
  assign add_a = req_a; // @[FP32FPU.scala 178:11]
  assign add_b = req_b; // @[FP32FPU.scala 179:11]
  assign add_roundingMode = req_roundingMode; // @[FP32FPU.scala 180:22]
  assign add_detectTininess = req_detectTininess; // @[FP32FPU.scala 181:24]
  assign sub_a = req_a; // @[FP32FPU.scala 183:11]
  assign sub_b = req_b; // @[FP32FPU.scala 184:11]
  assign sub_roundingMode = req_roundingMode; // @[FP32FPU.scala 185:22]
  assign sub_detectTininess = req_detectTininess; // @[FP32FPU.scala 186:24]
  assign mul_a = req_a; // @[FP32FPU.scala 188:11]
  assign mul_b = req_b; // @[FP32FPU.scala 189:11]
  assign mul_roundingMode = req_roundingMode; // @[FP32FPU.scala 190:22]
  assign mul_detectTininess = req_detectTininess; // @[FP32FPU.scala 191:24]
  assign fma_a = req_a; // @[FP32FPU.scala 193:11]
  assign fma_b = req_b; // @[FP32FPU.scala 194:11]
  assign fma_c = req_c; // @[FP32FPU.scala 195:11]
  assign fma_roundingMode = req_roundingMode; // @[FP32FPU.scala 196:22]
  assign fma_detectTininess = req_detectTininess; // @[FP32FPU.scala 197:24]
  assign i2f_intIn = req_int_in; // @[FP32FPU.scala 199:15]
  assign i2f_roundingMode = req_roundingMode; // @[FP32FPU.scala 200:22]
  assign f2i_in = req_a; // @[FP32FPU.scala 203:12]
  assign f2i_roundingMode = req_roundingMode; // @[FP32FPU.scala 204:22]
  assign compare_a = req_a; // @[FP32FPU.scala 206:15]
  assign compare_b = req_b; // @[FP32FPU.scala 207:15]
  assign compare_signaling = req_cmp_signaling; // @[FP32FPU.scala 208:23]
  always @(posedge clock) begin
    if (reset) begin // @[FP32FPU.scala 210:39]
      respValidReg <= 1'h0; // @[FP32FPU.scala 210:39]
    end else begin
      respValidReg <= _GEN_46;
    end
    if (reset) begin // @[FP32FPU.scala 211:36]
      respOpReg <= 3'h0; // @[FP32FPU.scala 211:36]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      respOpReg <= req_op; // @[FP32FPU.scala 267:19]
    end
    if (reset) begin // @[FP32FPU.scala 212:39]
      respFpOutReg <= 32'h0; // @[FP32FPU.scala 212:39]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respFpOutReg <= add_out; // @[FP32FPU.scala 233:27]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respFpOutReg <= sub_out; // @[FP32FPU.scala 237:27]
      end else begin
        respFpOutReg <= _GEN_24;
      end
    end
    if (reset) begin // @[FP32FPU.scala 213:40]
      respIntOutReg <= 32'h0; // @[FP32FPU.scala 213:40]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respIntOutReg <= 32'h0; // @[FP32FPU.scala 224:45]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respIntOutReg <= 32'h0; // @[FP32FPU.scala 224:45]
      end else begin
        respIntOutReg <= _GEN_26;
      end
    end
    if (reset) begin // @[FP32FPU.scala 214:39]
      respCmpLtReg <= 1'h0; // @[FP32FPU.scala 214:39]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respCmpLtReg <= 1'h0; // @[FP32FPU.scala 225:44]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respCmpLtReg <= 1'h0; // @[FP32FPU.scala 225:44]
      end else begin
        respCmpLtReg <= _GEN_28;
      end
    end
    if (reset) begin // @[FP32FPU.scala 215:39]
      respCmpEqReg <= 1'h0; // @[FP32FPU.scala 215:39]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respCmpEqReg <= 1'h0; // @[FP32FPU.scala 226:44]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respCmpEqReg <= 1'h0; // @[FP32FPU.scala 226:44]
      end else begin
        respCmpEqReg <= _GEN_29;
      end
    end
    if (reset) begin // @[FP32FPU.scala 216:39]
      respCmpGtReg <= 1'h0; // @[FP32FPU.scala 216:39]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respCmpGtReg <= 1'h0; // @[FP32FPU.scala 227:44]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respCmpGtReg <= 1'h0; // @[FP32FPU.scala 227:44]
      end else begin
        respCmpGtReg <= _GEN_30;
      end
    end
    if (reset) begin // @[FP32FPU.scala 217:48]
      respExceptionFlagsReg <= 5'h0; // @[FP32FPU.scala 217:48]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respExceptionFlagsReg <= add_exceptionFlags; // @[FP32FPU.scala 234:36]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respExceptionFlagsReg <= sub_exceptionFlags; // @[FP32FPU.scala 238:36]
      end else begin
        respExceptionFlagsReg <= _GEN_25;
      end
    end
    if (reset) begin // @[FP32FPU.scala 218:51]
      respIntExceptionFlagsReg <= 3'h0; // @[FP32FPU.scala 218:51]
    end else if (reqFire) begin // @[FP32FPU.scala 265:19]
      if (3'h0 == req_op) begin // @[FP32FPU.scala 231:20]
        respIntExceptionFlagsReg <= 3'h0; // @[FP32FPU.scala 229:56]
      end else if (3'h1 == req_op) begin // @[FP32FPU.scala 231:20]
        respIntExceptionFlagsReg <= 3'h0; // @[FP32FPU.scala 229:56]
      end else begin
        respIntExceptionFlagsReg <= _GEN_27;
      end
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  respValidReg = _RAND_0[0:0];
  _RAND_1 = {1{`RANDOM}};
  respOpReg = _RAND_1[2:0];
  _RAND_2 = {1{`RANDOM}};
  respFpOutReg = _RAND_2[31:0];
  _RAND_3 = {1{`RANDOM}};
  respIntOutReg = _RAND_3[31:0];
  _RAND_4 = {1{`RANDOM}};
  respCmpLtReg = _RAND_4[0:0];
  _RAND_5 = {1{`RANDOM}};
  respCmpEqReg = _RAND_5[0:0];
  _RAND_6 = {1{`RANDOM}};
  respCmpGtReg = _RAND_6[0:0];
  _RAND_7 = {1{`RANDOM}};
  respExceptionFlagsReg = _RAND_7[4:0];
  _RAND_8 = {1{`RANDOM}};
  respIntExceptionFlagsReg = _RAND_8[2:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
