module FP32Compare(
  input  [31:0] a,
  input  [31:0] b,
  input         signaling,
  output        lt,
  output        eq,
  output        gt,
  output [4:0]  exceptionFlags
);
  wire [32:0] compareRecFN_io_a; // @[FP32FPU.scala 136:38]
  wire [32:0] compareRecFN_io_b; // @[FP32FPU.scala 136:38]
  wire  compareRecFN_io_signaling; // @[FP32FPU.scala 136:38]
  wire  compareRecFN_io_lt; // @[FP32FPU.scala 136:38]
  wire  compareRecFN_io_eq; // @[FP32FPU.scala 136:38]
  wire  compareRecFN_io_gt; // @[FP32FPU.scala 136:38]
  wire [4:0] compareRecFN_io_exceptionFlags; // @[FP32FPU.scala 136:38]
  wire  compareRecFN_io_a_rawIn_sign = a[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] compareRecFN_io_a_rawIn_expIn = a[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] compareRecFN_io_a_rawIn_fractIn = a[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  compareRecFN_io_a_rawIn_isZeroExpIn = compareRecFN_io_a_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  compareRecFN_io_a_rawIn_isZeroFractIn = compareRecFN_io_a_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_23 = compareRecFN_io_a_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_24 = compareRecFN_io_a_rawIn_fractIn[2] ? 5'h14 :
    _compareRecFN_io_a_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_25 = compareRecFN_io_a_rawIn_fractIn[3] ? 5'h13 :
    _compareRecFN_io_a_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_26 = compareRecFN_io_a_rawIn_fractIn[4] ? 5'h12 :
    _compareRecFN_io_a_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_27 = compareRecFN_io_a_rawIn_fractIn[5] ? 5'h11 :
    _compareRecFN_io_a_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_28 = compareRecFN_io_a_rawIn_fractIn[6] ? 5'h10 :
    _compareRecFN_io_a_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_29 = compareRecFN_io_a_rawIn_fractIn[7] ? 5'hf :
    _compareRecFN_io_a_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_30 = compareRecFN_io_a_rawIn_fractIn[8] ? 5'he :
    _compareRecFN_io_a_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_31 = compareRecFN_io_a_rawIn_fractIn[9] ? 5'hd :
    _compareRecFN_io_a_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_32 = compareRecFN_io_a_rawIn_fractIn[10] ? 5'hc :
    _compareRecFN_io_a_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_33 = compareRecFN_io_a_rawIn_fractIn[11] ? 5'hb :
    _compareRecFN_io_a_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_34 = compareRecFN_io_a_rawIn_fractIn[12] ? 5'ha :
    _compareRecFN_io_a_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_35 = compareRecFN_io_a_rawIn_fractIn[13] ? 5'h9 :
    _compareRecFN_io_a_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_36 = compareRecFN_io_a_rawIn_fractIn[14] ? 5'h8 :
    _compareRecFN_io_a_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_37 = compareRecFN_io_a_rawIn_fractIn[15] ? 5'h7 :
    _compareRecFN_io_a_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_38 = compareRecFN_io_a_rawIn_fractIn[16] ? 5'h6 :
    _compareRecFN_io_a_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_39 = compareRecFN_io_a_rawIn_fractIn[17] ? 5'h5 :
    _compareRecFN_io_a_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_40 = compareRecFN_io_a_rawIn_fractIn[18] ? 5'h4 :
    _compareRecFN_io_a_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_41 = compareRecFN_io_a_rawIn_fractIn[19] ? 5'h3 :
    _compareRecFN_io_a_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_42 = compareRecFN_io_a_rawIn_fractIn[20] ? 5'h2 :
    _compareRecFN_io_a_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_a_rawIn_normDist_T_43 = compareRecFN_io_a_rawIn_fractIn[21] ? 5'h1 :
    _compareRecFN_io_a_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] compareRecFN_io_a_rawIn_normDist = compareRecFN_io_a_rawIn_fractIn[22] ? 5'h0 :
    _compareRecFN_io_a_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_8 = {{31'd0}, compareRecFN_io_a_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _compareRecFN_io_a_rawIn_subnormFract_T = _GEN_8 << compareRecFN_io_a_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] compareRecFN_io_a_rawIn_subnormFract = {_compareRecFN_io_a_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_0 = {{4'd0}, compareRecFN_io_a_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _compareRecFN_io_a_rawIn_adjustedExp_T = _GEN_0 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _compareRecFN_io_a_rawIn_adjustedExp_T_1 = compareRecFN_io_a_rawIn_isZeroExpIn ?
    _compareRecFN_io_a_rawIn_adjustedExp_T : {{1'd0}, compareRecFN_io_a_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _compareRecFN_io_a_rawIn_adjustedExp_T_2 = compareRecFN_io_a_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_1 = {{6'd0}, _compareRecFN_io_a_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _compareRecFN_io_a_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_1; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_2 = {{1'd0}, _compareRecFN_io_a_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] compareRecFN_io_a_rawIn_adjustedExp = _compareRecFN_io_a_rawIn_adjustedExp_T_1 + _GEN_2; // @[rawFloatFromFN.scala 57:9]
  wire  compareRecFN_io_a_rawIn_isZero = compareRecFN_io_a_rawIn_isZeroExpIn & compareRecFN_io_a_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  compareRecFN_io_a_rawIn_isSpecial = compareRecFN_io_a_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  compareRecFN_io_a_rawIn__isNaN = compareRecFN_io_a_rawIn_isSpecial & ~compareRecFN_io_a_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] compareRecFN_io_a_rawIn__sExp = {1'b0,$signed(compareRecFN_io_a_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _compareRecFN_io_a_rawIn_out_sig_T = ~compareRecFN_io_a_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _compareRecFN_io_a_rawIn_out_sig_T_2 = compareRecFN_io_a_rawIn_isZeroExpIn ?
    compareRecFN_io_a_rawIn_subnormFract : compareRecFN_io_a_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] compareRecFN_io_a_rawIn__sig = {1'h0,_compareRecFN_io_a_rawIn_out_sig_T,
    _compareRecFN_io_a_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _compareRecFN_io_a_T_1 = compareRecFN_io_a_rawIn_isZero ? 3'h0 : compareRecFN_io_a_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_3 = {{2'd0}, compareRecFN_io_a_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _compareRecFN_io_a_T_3 = _compareRecFN_io_a_T_1 | _GEN_3; // @[recFNFromFN.scala 48:76]
  wire [9:0] _compareRecFN_io_a_T_6 = {compareRecFN_io_a_rawIn_sign,_compareRecFN_io_a_T_3,compareRecFN_io_a_rawIn__sExp
    [5:0]}; // @[recFNFromFN.scala 49:45]
  wire  compareRecFN_io_b_rawIn_sign = b[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] compareRecFN_io_b_rawIn_expIn = b[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] compareRecFN_io_b_rawIn_fractIn = b[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  compareRecFN_io_b_rawIn_isZeroExpIn = compareRecFN_io_b_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  compareRecFN_io_b_rawIn_isZeroFractIn = compareRecFN_io_b_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_23 = compareRecFN_io_b_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_24 = compareRecFN_io_b_rawIn_fractIn[2] ? 5'h14 :
    _compareRecFN_io_b_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_25 = compareRecFN_io_b_rawIn_fractIn[3] ? 5'h13 :
    _compareRecFN_io_b_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_26 = compareRecFN_io_b_rawIn_fractIn[4] ? 5'h12 :
    _compareRecFN_io_b_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_27 = compareRecFN_io_b_rawIn_fractIn[5] ? 5'h11 :
    _compareRecFN_io_b_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_28 = compareRecFN_io_b_rawIn_fractIn[6] ? 5'h10 :
    _compareRecFN_io_b_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_29 = compareRecFN_io_b_rawIn_fractIn[7] ? 5'hf :
    _compareRecFN_io_b_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_30 = compareRecFN_io_b_rawIn_fractIn[8] ? 5'he :
    _compareRecFN_io_b_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_31 = compareRecFN_io_b_rawIn_fractIn[9] ? 5'hd :
    _compareRecFN_io_b_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_32 = compareRecFN_io_b_rawIn_fractIn[10] ? 5'hc :
    _compareRecFN_io_b_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_33 = compareRecFN_io_b_rawIn_fractIn[11] ? 5'hb :
    _compareRecFN_io_b_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_34 = compareRecFN_io_b_rawIn_fractIn[12] ? 5'ha :
    _compareRecFN_io_b_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_35 = compareRecFN_io_b_rawIn_fractIn[13] ? 5'h9 :
    _compareRecFN_io_b_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_36 = compareRecFN_io_b_rawIn_fractIn[14] ? 5'h8 :
    _compareRecFN_io_b_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_37 = compareRecFN_io_b_rawIn_fractIn[15] ? 5'h7 :
    _compareRecFN_io_b_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_38 = compareRecFN_io_b_rawIn_fractIn[16] ? 5'h6 :
    _compareRecFN_io_b_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_39 = compareRecFN_io_b_rawIn_fractIn[17] ? 5'h5 :
    _compareRecFN_io_b_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_40 = compareRecFN_io_b_rawIn_fractIn[18] ? 5'h4 :
    _compareRecFN_io_b_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_41 = compareRecFN_io_b_rawIn_fractIn[19] ? 5'h3 :
    _compareRecFN_io_b_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_42 = compareRecFN_io_b_rawIn_fractIn[20] ? 5'h2 :
    _compareRecFN_io_b_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _compareRecFN_io_b_rawIn_normDist_T_43 = compareRecFN_io_b_rawIn_fractIn[21] ? 5'h1 :
    _compareRecFN_io_b_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] compareRecFN_io_b_rawIn_normDist = compareRecFN_io_b_rawIn_fractIn[22] ? 5'h0 :
    _compareRecFN_io_b_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_9 = {{31'd0}, compareRecFN_io_b_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _compareRecFN_io_b_rawIn_subnormFract_T = _GEN_9 << compareRecFN_io_b_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] compareRecFN_io_b_rawIn_subnormFract = {_compareRecFN_io_b_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_4 = {{4'd0}, compareRecFN_io_b_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _compareRecFN_io_b_rawIn_adjustedExp_T = _GEN_4 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _compareRecFN_io_b_rawIn_adjustedExp_T_1 = compareRecFN_io_b_rawIn_isZeroExpIn ?
    _compareRecFN_io_b_rawIn_adjustedExp_T : {{1'd0}, compareRecFN_io_b_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _compareRecFN_io_b_rawIn_adjustedExp_T_2 = compareRecFN_io_b_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_5 = {{6'd0}, _compareRecFN_io_b_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _compareRecFN_io_b_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_5; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_6 = {{1'd0}, _compareRecFN_io_b_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] compareRecFN_io_b_rawIn_adjustedExp = _compareRecFN_io_b_rawIn_adjustedExp_T_1 + _GEN_6; // @[rawFloatFromFN.scala 57:9]
  wire  compareRecFN_io_b_rawIn_isZero = compareRecFN_io_b_rawIn_isZeroExpIn & compareRecFN_io_b_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  compareRecFN_io_b_rawIn_isSpecial = compareRecFN_io_b_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  compareRecFN_io_b_rawIn__isNaN = compareRecFN_io_b_rawIn_isSpecial & ~compareRecFN_io_b_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] compareRecFN_io_b_rawIn__sExp = {1'b0,$signed(compareRecFN_io_b_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _compareRecFN_io_b_rawIn_out_sig_T = ~compareRecFN_io_b_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _compareRecFN_io_b_rawIn_out_sig_T_2 = compareRecFN_io_b_rawIn_isZeroExpIn ?
    compareRecFN_io_b_rawIn_subnormFract : compareRecFN_io_b_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] compareRecFN_io_b_rawIn__sig = {1'h0,_compareRecFN_io_b_rawIn_out_sig_T,
    _compareRecFN_io_b_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _compareRecFN_io_b_T_1 = compareRecFN_io_b_rawIn_isZero ? 3'h0 : compareRecFN_io_b_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_7 = {{2'd0}, compareRecFN_io_b_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _compareRecFN_io_b_T_3 = _compareRecFN_io_b_T_1 | _GEN_7; // @[recFNFromFN.scala 48:76]
  wire [9:0] _compareRecFN_io_b_T_6 = {compareRecFN_io_b_rawIn_sign,_compareRecFN_io_b_T_3,compareRecFN_io_b_rawIn__sExp
    [5:0]}; // @[recFNFromFN.scala 49:45]
  CompareRecFN compareRecFN ( // @[FP32FPU.scala 136:38]
    .io_a(compareRecFN_io_a),
    .io_b(compareRecFN_io_b),
    .io_signaling(compareRecFN_io_signaling),
    .io_lt(compareRecFN_io_lt),
    .io_eq(compareRecFN_io_eq),
    .io_gt(compareRecFN_io_gt),
    .io_exceptionFlags(compareRecFN_io_exceptionFlags)
  );
  assign lt = compareRecFN_io_lt; // @[FP32FPU.scala 141:8]
  assign eq = compareRecFN_io_eq; // @[FP32FPU.scala 142:8]
  assign gt = compareRecFN_io_gt; // @[FP32FPU.scala 143:8]
  assign exceptionFlags = compareRecFN_io_exceptionFlags; // @[FP32FPU.scala 144:20]
  assign compareRecFN_io_a = {_compareRecFN_io_a_T_6,compareRecFN_io_a_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign compareRecFN_io_b = {_compareRecFN_io_b_T_6,compareRecFN_io_b_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign compareRecFN_io_signaling = signaling; // @[FP32FPU.scala 139:31]
endmodule
