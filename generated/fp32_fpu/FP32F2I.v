module FP32F2I(
  input  [31:0] in,
  input  [2:0]  roundingMode,
  output [31:0] intOut,
  output [2:0]  intExceptionFlags,
  output [4:0]  exceptionFlags
);
  wire [32:0] recFNToIN_io_in; // @[FP32FPU.scala 117:35]
  wire [2:0] recFNToIN_io_roundingMode; // @[FP32FPU.scala 117:35]
  wire [31:0] recFNToIN_io_out; // @[FP32FPU.scala 117:35]
  wire [2:0] recFNToIN_io_intExceptionFlags; // @[FP32FPU.scala 117:35]
  wire  recFNToIN_io_in_rawIn_sign = in[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] recFNToIN_io_in_rawIn_expIn = in[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] recFNToIN_io_in_rawIn_fractIn = in[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  recFNToIN_io_in_rawIn_isZeroExpIn = recFNToIN_io_in_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  recFNToIN_io_in_rawIn_isZeroFractIn = recFNToIN_io_in_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_23 = recFNToIN_io_in_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_24 = recFNToIN_io_in_rawIn_fractIn[2] ? 5'h14 :
    _recFNToIN_io_in_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_25 = recFNToIN_io_in_rawIn_fractIn[3] ? 5'h13 :
    _recFNToIN_io_in_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_26 = recFNToIN_io_in_rawIn_fractIn[4] ? 5'h12 :
    _recFNToIN_io_in_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_27 = recFNToIN_io_in_rawIn_fractIn[5] ? 5'h11 :
    _recFNToIN_io_in_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_28 = recFNToIN_io_in_rawIn_fractIn[6] ? 5'h10 :
    _recFNToIN_io_in_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_29 = recFNToIN_io_in_rawIn_fractIn[7] ? 5'hf :
    _recFNToIN_io_in_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_30 = recFNToIN_io_in_rawIn_fractIn[8] ? 5'he :
    _recFNToIN_io_in_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_31 = recFNToIN_io_in_rawIn_fractIn[9] ? 5'hd :
    _recFNToIN_io_in_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_32 = recFNToIN_io_in_rawIn_fractIn[10] ? 5'hc :
    _recFNToIN_io_in_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_33 = recFNToIN_io_in_rawIn_fractIn[11] ? 5'hb :
    _recFNToIN_io_in_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_34 = recFNToIN_io_in_rawIn_fractIn[12] ? 5'ha :
    _recFNToIN_io_in_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_35 = recFNToIN_io_in_rawIn_fractIn[13] ? 5'h9 :
    _recFNToIN_io_in_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_36 = recFNToIN_io_in_rawIn_fractIn[14] ? 5'h8 :
    _recFNToIN_io_in_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_37 = recFNToIN_io_in_rawIn_fractIn[15] ? 5'h7 :
    _recFNToIN_io_in_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_38 = recFNToIN_io_in_rawIn_fractIn[16] ? 5'h6 :
    _recFNToIN_io_in_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_39 = recFNToIN_io_in_rawIn_fractIn[17] ? 5'h5 :
    _recFNToIN_io_in_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_40 = recFNToIN_io_in_rawIn_fractIn[18] ? 5'h4 :
    _recFNToIN_io_in_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_41 = recFNToIN_io_in_rawIn_fractIn[19] ? 5'h3 :
    _recFNToIN_io_in_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_42 = recFNToIN_io_in_rawIn_fractIn[20] ? 5'h2 :
    _recFNToIN_io_in_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _recFNToIN_io_in_rawIn_normDist_T_43 = recFNToIN_io_in_rawIn_fractIn[21] ? 5'h1 :
    _recFNToIN_io_in_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] recFNToIN_io_in_rawIn_normDist = recFNToIN_io_in_rawIn_fractIn[22] ? 5'h0 :
    _recFNToIN_io_in_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_4 = {{31'd0}, recFNToIN_io_in_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _recFNToIN_io_in_rawIn_subnormFract_T = _GEN_4 << recFNToIN_io_in_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] recFNToIN_io_in_rawIn_subnormFract = {_recFNToIN_io_in_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_0 = {{4'd0}, recFNToIN_io_in_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _recFNToIN_io_in_rawIn_adjustedExp_T = _GEN_0 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _recFNToIN_io_in_rawIn_adjustedExp_T_1 = recFNToIN_io_in_rawIn_isZeroExpIn ?
    _recFNToIN_io_in_rawIn_adjustedExp_T : {{1'd0}, recFNToIN_io_in_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _recFNToIN_io_in_rawIn_adjustedExp_T_2 = recFNToIN_io_in_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_1 = {{6'd0}, _recFNToIN_io_in_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _recFNToIN_io_in_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_1; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_2 = {{1'd0}, _recFNToIN_io_in_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] recFNToIN_io_in_rawIn_adjustedExp = _recFNToIN_io_in_rawIn_adjustedExp_T_1 + _GEN_2; // @[rawFloatFromFN.scala 57:9]
  wire  recFNToIN_io_in_rawIn_isZero = recFNToIN_io_in_rawIn_isZeroExpIn & recFNToIN_io_in_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  recFNToIN_io_in_rawIn_isSpecial = recFNToIN_io_in_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  recFNToIN_io_in_rawIn__isNaN = recFNToIN_io_in_rawIn_isSpecial & ~recFNToIN_io_in_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] recFNToIN_io_in_rawIn__sExp = {1'b0,$signed(recFNToIN_io_in_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _recFNToIN_io_in_rawIn_out_sig_T = ~recFNToIN_io_in_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _recFNToIN_io_in_rawIn_out_sig_T_2 = recFNToIN_io_in_rawIn_isZeroExpIn ?
    recFNToIN_io_in_rawIn_subnormFract : recFNToIN_io_in_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] recFNToIN_io_in_rawIn__sig = {1'h0,_recFNToIN_io_in_rawIn_out_sig_T,_recFNToIN_io_in_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _recFNToIN_io_in_T_1 = recFNToIN_io_in_rawIn_isZero ? 3'h0 : recFNToIN_io_in_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_3 = {{2'd0}, recFNToIN_io_in_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _recFNToIN_io_in_T_3 = _recFNToIN_io_in_T_1 | _GEN_3; // @[recFNFromFN.scala 48:76]
  wire [9:0] _recFNToIN_io_in_T_6 = {recFNToIN_io_in_rawIn_sign,_recFNToIN_io_in_T_3,recFNToIN_io_in_rawIn__sExp[5:0]}; // @[recFNFromFN.scala 49:45]
  wire  _exceptionFlags_T_1 = |recFNToIN_io_intExceptionFlags[2:1]; // @[FP32FPU.scala 124:64]
  wire [3:0] exceptionFlags_hi = {_exceptionFlags_T_1,3'h0}; // @[Cat.scala 33:92]
  RecFNToIN_e8_s24_i32 recFNToIN ( // @[FP32FPU.scala 117:35]
    .io_in(recFNToIN_io_in),
    .io_roundingMode(recFNToIN_io_roundingMode),
    .io_out(recFNToIN_io_out),
    .io_intExceptionFlags(recFNToIN_io_intExceptionFlags)
  );
  assign intOut = recFNToIN_io_out; // @[FP32FPU.scala 122:12]
  assign intExceptionFlags = recFNToIN_io_intExceptionFlags; // @[FP32FPU.scala 123:23]
  assign exceptionFlags = {exceptionFlags_hi,recFNToIN_io_intExceptionFlags[0]}; // @[Cat.scala 33:92]
  assign recFNToIN_io_in = {_recFNToIN_io_in_T_6,recFNToIN_io_in_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign recFNToIN_io_roundingMode = roundingMode; // @[FP32FPU.scala 119:31]
endmodule
