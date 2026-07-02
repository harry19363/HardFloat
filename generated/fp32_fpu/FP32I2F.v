module FP32I2F(
  input  [31:0] intIn,
  input  [2:0]  roundingMode,
  output [31:0] out,
  output [4:0]  exceptionFlags
);
  wire [31:0] inToRecFN_io_in; // @[FP32FPU.scala 100:35]
  wire [2:0] inToRecFN_io_roundingMode; // @[FP32FPU.scala 100:35]
  wire [32:0] inToRecFN_io_out; // @[FP32FPU.scala 100:35]
  wire [4:0] inToRecFN_io_exceptionFlags; // @[FP32FPU.scala 100:35]
  wire [8:0] out_rawIn_exp = inToRecFN_io_out[31:23]; // @[rawFloatFromRecFN.scala 51:21]
  wire  out_rawIn_isZero = out_rawIn_exp[8:6] == 3'h0; // @[rawFloatFromRecFN.scala 52:53]
  wire  out_rawIn_isSpecial = out_rawIn_exp[8:7] == 2'h3; // @[rawFloatFromRecFN.scala 53:53]
  wire  out_rawIn__isNaN = out_rawIn_isSpecial & out_rawIn_exp[6]; // @[rawFloatFromRecFN.scala 56:33]
  wire  out_rawIn__isInf = out_rawIn_isSpecial & ~out_rawIn_exp[6]; // @[rawFloatFromRecFN.scala 57:33]
  wire  out_rawIn__sign = inToRecFN_io_out[32]; // @[rawFloatFromRecFN.scala 59:25]
  wire [9:0] out_rawIn__sExp = {1'b0,$signed(out_rawIn_exp)}; // @[rawFloatFromRecFN.scala 60:27]
  wire  _out_rawIn_out_sig_T = ~out_rawIn_isZero; // @[rawFloatFromRecFN.scala 61:35]
  wire [24:0] out_rawIn__sig = {1'h0,_out_rawIn_out_sig_T,inToRecFN_io_out[22:0]}; // @[rawFloatFromRecFN.scala 61:44]
  wire  out_isSubnormal = $signed(out_rawIn__sExp) < 10'sh82; // @[fNFromRecFN.scala 51:38]
  wire [4:0] out_denormShiftDist = 5'h1 - out_rawIn__sExp[4:0]; // @[fNFromRecFN.scala 52:35]
  wire [23:0] _out_denormFract_T_1 = out_rawIn__sig[24:1] >> out_denormShiftDist; // @[fNFromRecFN.scala 53:42]
  wire [22:0] out_denormFract = _out_denormFract_T_1[22:0]; // @[fNFromRecFN.scala 53:60]
  wire [7:0] _out_expOut_T_2 = out_rawIn__sExp[7:0] - 8'h81; // @[fNFromRecFN.scala 58:45]
  wire [7:0] _out_expOut_T_3 = out_isSubnormal ? 8'h0 : _out_expOut_T_2; // @[fNFromRecFN.scala 56:16]
  wire  _out_expOut_T_4 = out_rawIn__isNaN | out_rawIn__isInf; // @[fNFromRecFN.scala 60:44]
  wire [7:0] _out_expOut_T_6 = _out_expOut_T_4 ? 8'hff : 8'h0; // @[Bitwise.scala 77:12]
  wire [7:0] out_expOut = _out_expOut_T_3 | _out_expOut_T_6; // @[fNFromRecFN.scala 60:15]
  wire [22:0] _out_fractOut_T_1 = out_rawIn__isInf ? 23'h0 : out_rawIn__sig[22:0]; // @[fNFromRecFN.scala 64:20]
  wire [22:0] out_fractOut = out_isSubnormal ? out_denormFract : _out_fractOut_T_1; // @[fNFromRecFN.scala 62:16]
  wire [8:0] out_hi = {out_rawIn__sign,out_expOut}; // @[Cat.scala 33:92]
  INToRecFN_i32_e8_s24 inToRecFN ( // @[FP32FPU.scala 100:35]
    .io_in(inToRecFN_io_in),
    .io_roundingMode(inToRecFN_io_roundingMode),
    .io_out(inToRecFN_io_out),
    .io_exceptionFlags(inToRecFN_io_exceptionFlags)
  );
  assign out = {out_hi,out_fractOut}; // @[Cat.scala 33:92]
  assign exceptionFlags = inToRecFN_io_exceptionFlags; // @[FP32FPU.scala 107:20]
  assign inToRecFN_io_in = intIn; // @[FP32FPU.scala 102:21]
  assign inToRecFN_io_roundingMode = roundingMode; // @[FP32FPU.scala 103:31]
endmodule
