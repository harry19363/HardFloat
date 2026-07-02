module FP32Mul(
  input  [31:0] a,
  input  [31:0] b,
  input  [2:0]  roundingMode,
  input         detectTininess,
  output [31:0] out,
  output [4:0]  exceptionFlags
);
  wire [32:0] mulRecFN_io_a; // @[FP32FPU.scala 62:34]
  wire [32:0] mulRecFN_io_b; // @[FP32FPU.scala 62:34]
  wire [2:0] mulRecFN_io_roundingMode; // @[FP32FPU.scala 62:34]
  wire  mulRecFN_io_detectTininess; // @[FP32FPU.scala 62:34]
  wire [32:0] mulRecFN_io_out; // @[FP32FPU.scala 62:34]
  wire [4:0] mulRecFN_io_exceptionFlags; // @[FP32FPU.scala 62:34]
  wire  mulRecFN_io_a_rawIn_sign = a[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] mulRecFN_io_a_rawIn_expIn = a[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] mulRecFN_io_a_rawIn_fractIn = a[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  mulRecFN_io_a_rawIn_isZeroExpIn = mulRecFN_io_a_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  mulRecFN_io_a_rawIn_isZeroFractIn = mulRecFN_io_a_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_23 = mulRecFN_io_a_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_24 = mulRecFN_io_a_rawIn_fractIn[2] ? 5'h14 :
    _mulRecFN_io_a_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_25 = mulRecFN_io_a_rawIn_fractIn[3] ? 5'h13 :
    _mulRecFN_io_a_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_26 = mulRecFN_io_a_rawIn_fractIn[4] ? 5'h12 :
    _mulRecFN_io_a_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_27 = mulRecFN_io_a_rawIn_fractIn[5] ? 5'h11 :
    _mulRecFN_io_a_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_28 = mulRecFN_io_a_rawIn_fractIn[6] ? 5'h10 :
    _mulRecFN_io_a_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_29 = mulRecFN_io_a_rawIn_fractIn[7] ? 5'hf :
    _mulRecFN_io_a_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_30 = mulRecFN_io_a_rawIn_fractIn[8] ? 5'he :
    _mulRecFN_io_a_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_31 = mulRecFN_io_a_rawIn_fractIn[9] ? 5'hd :
    _mulRecFN_io_a_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_32 = mulRecFN_io_a_rawIn_fractIn[10] ? 5'hc :
    _mulRecFN_io_a_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_33 = mulRecFN_io_a_rawIn_fractIn[11] ? 5'hb :
    _mulRecFN_io_a_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_34 = mulRecFN_io_a_rawIn_fractIn[12] ? 5'ha :
    _mulRecFN_io_a_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_35 = mulRecFN_io_a_rawIn_fractIn[13] ? 5'h9 :
    _mulRecFN_io_a_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_36 = mulRecFN_io_a_rawIn_fractIn[14] ? 5'h8 :
    _mulRecFN_io_a_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_37 = mulRecFN_io_a_rawIn_fractIn[15] ? 5'h7 :
    _mulRecFN_io_a_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_38 = mulRecFN_io_a_rawIn_fractIn[16] ? 5'h6 :
    _mulRecFN_io_a_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_39 = mulRecFN_io_a_rawIn_fractIn[17] ? 5'h5 :
    _mulRecFN_io_a_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_40 = mulRecFN_io_a_rawIn_fractIn[18] ? 5'h4 :
    _mulRecFN_io_a_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_41 = mulRecFN_io_a_rawIn_fractIn[19] ? 5'h3 :
    _mulRecFN_io_a_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_42 = mulRecFN_io_a_rawIn_fractIn[20] ? 5'h2 :
    _mulRecFN_io_a_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_a_rawIn_normDist_T_43 = mulRecFN_io_a_rawIn_fractIn[21] ? 5'h1 :
    _mulRecFN_io_a_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] mulRecFN_io_a_rawIn_normDist = mulRecFN_io_a_rawIn_fractIn[22] ? 5'h0 : _mulRecFN_io_a_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_8 = {{31'd0}, mulRecFN_io_a_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _mulRecFN_io_a_rawIn_subnormFract_T = _GEN_8 << mulRecFN_io_a_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] mulRecFN_io_a_rawIn_subnormFract = {_mulRecFN_io_a_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_0 = {{4'd0}, mulRecFN_io_a_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _mulRecFN_io_a_rawIn_adjustedExp_T = _GEN_0 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _mulRecFN_io_a_rawIn_adjustedExp_T_1 = mulRecFN_io_a_rawIn_isZeroExpIn ? _mulRecFN_io_a_rawIn_adjustedExp_T
     : {{1'd0}, mulRecFN_io_a_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _mulRecFN_io_a_rawIn_adjustedExp_T_2 = mulRecFN_io_a_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_1 = {{6'd0}, _mulRecFN_io_a_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _mulRecFN_io_a_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_1; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_2 = {{1'd0}, _mulRecFN_io_a_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] mulRecFN_io_a_rawIn_adjustedExp = _mulRecFN_io_a_rawIn_adjustedExp_T_1 + _GEN_2; // @[rawFloatFromFN.scala 57:9]
  wire  mulRecFN_io_a_rawIn_isZero = mulRecFN_io_a_rawIn_isZeroExpIn & mulRecFN_io_a_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  mulRecFN_io_a_rawIn_isSpecial = mulRecFN_io_a_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  mulRecFN_io_a_rawIn__isNaN = mulRecFN_io_a_rawIn_isSpecial & ~mulRecFN_io_a_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] mulRecFN_io_a_rawIn__sExp = {1'b0,$signed(mulRecFN_io_a_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _mulRecFN_io_a_rawIn_out_sig_T = ~mulRecFN_io_a_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _mulRecFN_io_a_rawIn_out_sig_T_2 = mulRecFN_io_a_rawIn_isZeroExpIn ? mulRecFN_io_a_rawIn_subnormFract :
    mulRecFN_io_a_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] mulRecFN_io_a_rawIn__sig = {1'h0,_mulRecFN_io_a_rawIn_out_sig_T,_mulRecFN_io_a_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _mulRecFN_io_a_T_1 = mulRecFN_io_a_rawIn_isZero ? 3'h0 : mulRecFN_io_a_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_3 = {{2'd0}, mulRecFN_io_a_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _mulRecFN_io_a_T_3 = _mulRecFN_io_a_T_1 | _GEN_3; // @[recFNFromFN.scala 48:76]
  wire [9:0] _mulRecFN_io_a_T_6 = {mulRecFN_io_a_rawIn_sign,_mulRecFN_io_a_T_3,mulRecFN_io_a_rawIn__sExp[5:0]}; // @[recFNFromFN.scala 49:45]
  wire  mulRecFN_io_b_rawIn_sign = b[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] mulRecFN_io_b_rawIn_expIn = b[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] mulRecFN_io_b_rawIn_fractIn = b[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  mulRecFN_io_b_rawIn_isZeroExpIn = mulRecFN_io_b_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  mulRecFN_io_b_rawIn_isZeroFractIn = mulRecFN_io_b_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_23 = mulRecFN_io_b_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_24 = mulRecFN_io_b_rawIn_fractIn[2] ? 5'h14 :
    _mulRecFN_io_b_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_25 = mulRecFN_io_b_rawIn_fractIn[3] ? 5'h13 :
    _mulRecFN_io_b_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_26 = mulRecFN_io_b_rawIn_fractIn[4] ? 5'h12 :
    _mulRecFN_io_b_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_27 = mulRecFN_io_b_rawIn_fractIn[5] ? 5'h11 :
    _mulRecFN_io_b_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_28 = mulRecFN_io_b_rawIn_fractIn[6] ? 5'h10 :
    _mulRecFN_io_b_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_29 = mulRecFN_io_b_rawIn_fractIn[7] ? 5'hf :
    _mulRecFN_io_b_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_30 = mulRecFN_io_b_rawIn_fractIn[8] ? 5'he :
    _mulRecFN_io_b_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_31 = mulRecFN_io_b_rawIn_fractIn[9] ? 5'hd :
    _mulRecFN_io_b_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_32 = mulRecFN_io_b_rawIn_fractIn[10] ? 5'hc :
    _mulRecFN_io_b_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_33 = mulRecFN_io_b_rawIn_fractIn[11] ? 5'hb :
    _mulRecFN_io_b_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_34 = mulRecFN_io_b_rawIn_fractIn[12] ? 5'ha :
    _mulRecFN_io_b_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_35 = mulRecFN_io_b_rawIn_fractIn[13] ? 5'h9 :
    _mulRecFN_io_b_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_36 = mulRecFN_io_b_rawIn_fractIn[14] ? 5'h8 :
    _mulRecFN_io_b_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_37 = mulRecFN_io_b_rawIn_fractIn[15] ? 5'h7 :
    _mulRecFN_io_b_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_38 = mulRecFN_io_b_rawIn_fractIn[16] ? 5'h6 :
    _mulRecFN_io_b_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_39 = mulRecFN_io_b_rawIn_fractIn[17] ? 5'h5 :
    _mulRecFN_io_b_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_40 = mulRecFN_io_b_rawIn_fractIn[18] ? 5'h4 :
    _mulRecFN_io_b_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_41 = mulRecFN_io_b_rawIn_fractIn[19] ? 5'h3 :
    _mulRecFN_io_b_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_42 = mulRecFN_io_b_rawIn_fractIn[20] ? 5'h2 :
    _mulRecFN_io_b_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _mulRecFN_io_b_rawIn_normDist_T_43 = mulRecFN_io_b_rawIn_fractIn[21] ? 5'h1 :
    _mulRecFN_io_b_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] mulRecFN_io_b_rawIn_normDist = mulRecFN_io_b_rawIn_fractIn[22] ? 5'h0 : _mulRecFN_io_b_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_9 = {{31'd0}, mulRecFN_io_b_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _mulRecFN_io_b_rawIn_subnormFract_T = _GEN_9 << mulRecFN_io_b_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] mulRecFN_io_b_rawIn_subnormFract = {_mulRecFN_io_b_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_4 = {{4'd0}, mulRecFN_io_b_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _mulRecFN_io_b_rawIn_adjustedExp_T = _GEN_4 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _mulRecFN_io_b_rawIn_adjustedExp_T_1 = mulRecFN_io_b_rawIn_isZeroExpIn ? _mulRecFN_io_b_rawIn_adjustedExp_T
     : {{1'd0}, mulRecFN_io_b_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _mulRecFN_io_b_rawIn_adjustedExp_T_2 = mulRecFN_io_b_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_5 = {{6'd0}, _mulRecFN_io_b_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _mulRecFN_io_b_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_5; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_6 = {{1'd0}, _mulRecFN_io_b_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] mulRecFN_io_b_rawIn_adjustedExp = _mulRecFN_io_b_rawIn_adjustedExp_T_1 + _GEN_6; // @[rawFloatFromFN.scala 57:9]
  wire  mulRecFN_io_b_rawIn_isZero = mulRecFN_io_b_rawIn_isZeroExpIn & mulRecFN_io_b_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  mulRecFN_io_b_rawIn_isSpecial = mulRecFN_io_b_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  mulRecFN_io_b_rawIn__isNaN = mulRecFN_io_b_rawIn_isSpecial & ~mulRecFN_io_b_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] mulRecFN_io_b_rawIn__sExp = {1'b0,$signed(mulRecFN_io_b_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _mulRecFN_io_b_rawIn_out_sig_T = ~mulRecFN_io_b_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _mulRecFN_io_b_rawIn_out_sig_T_2 = mulRecFN_io_b_rawIn_isZeroExpIn ? mulRecFN_io_b_rawIn_subnormFract :
    mulRecFN_io_b_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] mulRecFN_io_b_rawIn__sig = {1'h0,_mulRecFN_io_b_rawIn_out_sig_T,_mulRecFN_io_b_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _mulRecFN_io_b_T_1 = mulRecFN_io_b_rawIn_isZero ? 3'h0 : mulRecFN_io_b_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_7 = {{2'd0}, mulRecFN_io_b_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _mulRecFN_io_b_T_3 = _mulRecFN_io_b_T_1 | _GEN_7; // @[recFNFromFN.scala 48:76]
  wire [9:0] _mulRecFN_io_b_T_6 = {mulRecFN_io_b_rawIn_sign,_mulRecFN_io_b_T_3,mulRecFN_io_b_rawIn__sExp[5:0]}; // @[recFNFromFN.scala 49:45]
  wire [8:0] out_rawIn_exp = mulRecFN_io_out[31:23]; // @[rawFloatFromRecFN.scala 51:21]
  wire  out_rawIn_isZero = out_rawIn_exp[8:6] == 3'h0; // @[rawFloatFromRecFN.scala 52:53]
  wire  out_rawIn_isSpecial = out_rawIn_exp[8:7] == 2'h3; // @[rawFloatFromRecFN.scala 53:53]
  wire  out_rawIn__isNaN = out_rawIn_isSpecial & out_rawIn_exp[6]; // @[rawFloatFromRecFN.scala 56:33]
  wire  out_rawIn__isInf = out_rawIn_isSpecial & ~out_rawIn_exp[6]; // @[rawFloatFromRecFN.scala 57:33]
  wire  out_rawIn__sign = mulRecFN_io_out[32]; // @[rawFloatFromRecFN.scala 59:25]
  wire [9:0] out_rawIn__sExp = {1'b0,$signed(out_rawIn_exp)}; // @[rawFloatFromRecFN.scala 60:27]
  wire  _out_rawIn_out_sig_T = ~out_rawIn_isZero; // @[rawFloatFromRecFN.scala 61:35]
  wire [24:0] out_rawIn__sig = {1'h0,_out_rawIn_out_sig_T,mulRecFN_io_out[22:0]}; // @[rawFloatFromRecFN.scala 61:44]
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
  MulRecFN mulRecFN ( // @[FP32FPU.scala 62:34]
    .io_a(mulRecFN_io_a),
    .io_b(mulRecFN_io_b),
    .io_roundingMode(mulRecFN_io_roundingMode),
    .io_detectTininess(mulRecFN_io_detectTininess),
    .io_out(mulRecFN_io_out),
    .io_exceptionFlags(mulRecFN_io_exceptionFlags)
  );
  assign out = {out_hi,out_fractOut}; // @[Cat.scala 33:92]
  assign exceptionFlags = mulRecFN_io_exceptionFlags; // @[FP32FPU.scala 69:20]
  assign mulRecFN_io_a = {_mulRecFN_io_a_T_6,mulRecFN_io_a_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign mulRecFN_io_b = {_mulRecFN_io_b_T_6,mulRecFN_io_b_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign mulRecFN_io_roundingMode = roundingMode; // @[FP32FPU.scala 65:30]
  assign mulRecFN_io_detectTininess = detectTininess; // @[FP32FPU.scala 66:32]
endmodule
