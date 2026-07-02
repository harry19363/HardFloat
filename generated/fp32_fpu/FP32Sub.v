module FP32Sub(
  input  [31:0] a,
  input  [31:0] b,
  input  [2:0]  roundingMode,
  input         detectTininess,
  output [31:0] out,
  output [4:0]  exceptionFlags
);
  wire  addRecFN_io_subOp; // @[FP32FPU.scala 43:34]
  wire [32:0] addRecFN_io_a; // @[FP32FPU.scala 43:34]
  wire [32:0] addRecFN_io_b; // @[FP32FPU.scala 43:34]
  wire [2:0] addRecFN_io_roundingMode; // @[FP32FPU.scala 43:34]
  wire  addRecFN_io_detectTininess; // @[FP32FPU.scala 43:34]
  wire [32:0] addRecFN_io_out; // @[FP32FPU.scala 43:34]
  wire [4:0] addRecFN_io_exceptionFlags; // @[FP32FPU.scala 43:34]
  wire  addRecFN_io_a_rawIn_sign = a[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] addRecFN_io_a_rawIn_expIn = a[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] addRecFN_io_a_rawIn_fractIn = a[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  addRecFN_io_a_rawIn_isZeroExpIn = addRecFN_io_a_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  addRecFN_io_a_rawIn_isZeroFractIn = addRecFN_io_a_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_23 = addRecFN_io_a_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_24 = addRecFN_io_a_rawIn_fractIn[2] ? 5'h14 :
    _addRecFN_io_a_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_25 = addRecFN_io_a_rawIn_fractIn[3] ? 5'h13 :
    _addRecFN_io_a_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_26 = addRecFN_io_a_rawIn_fractIn[4] ? 5'h12 :
    _addRecFN_io_a_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_27 = addRecFN_io_a_rawIn_fractIn[5] ? 5'h11 :
    _addRecFN_io_a_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_28 = addRecFN_io_a_rawIn_fractIn[6] ? 5'h10 :
    _addRecFN_io_a_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_29 = addRecFN_io_a_rawIn_fractIn[7] ? 5'hf :
    _addRecFN_io_a_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_30 = addRecFN_io_a_rawIn_fractIn[8] ? 5'he :
    _addRecFN_io_a_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_31 = addRecFN_io_a_rawIn_fractIn[9] ? 5'hd :
    _addRecFN_io_a_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_32 = addRecFN_io_a_rawIn_fractIn[10] ? 5'hc :
    _addRecFN_io_a_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_33 = addRecFN_io_a_rawIn_fractIn[11] ? 5'hb :
    _addRecFN_io_a_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_34 = addRecFN_io_a_rawIn_fractIn[12] ? 5'ha :
    _addRecFN_io_a_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_35 = addRecFN_io_a_rawIn_fractIn[13] ? 5'h9 :
    _addRecFN_io_a_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_36 = addRecFN_io_a_rawIn_fractIn[14] ? 5'h8 :
    _addRecFN_io_a_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_37 = addRecFN_io_a_rawIn_fractIn[15] ? 5'h7 :
    _addRecFN_io_a_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_38 = addRecFN_io_a_rawIn_fractIn[16] ? 5'h6 :
    _addRecFN_io_a_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_39 = addRecFN_io_a_rawIn_fractIn[17] ? 5'h5 :
    _addRecFN_io_a_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_40 = addRecFN_io_a_rawIn_fractIn[18] ? 5'h4 :
    _addRecFN_io_a_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_41 = addRecFN_io_a_rawIn_fractIn[19] ? 5'h3 :
    _addRecFN_io_a_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_42 = addRecFN_io_a_rawIn_fractIn[20] ? 5'h2 :
    _addRecFN_io_a_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_a_rawIn_normDist_T_43 = addRecFN_io_a_rawIn_fractIn[21] ? 5'h1 :
    _addRecFN_io_a_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] addRecFN_io_a_rawIn_normDist = addRecFN_io_a_rawIn_fractIn[22] ? 5'h0 : _addRecFN_io_a_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_8 = {{31'd0}, addRecFN_io_a_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _addRecFN_io_a_rawIn_subnormFract_T = _GEN_8 << addRecFN_io_a_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] addRecFN_io_a_rawIn_subnormFract = {_addRecFN_io_a_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_0 = {{4'd0}, addRecFN_io_a_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _addRecFN_io_a_rawIn_adjustedExp_T = _GEN_0 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _addRecFN_io_a_rawIn_adjustedExp_T_1 = addRecFN_io_a_rawIn_isZeroExpIn ? _addRecFN_io_a_rawIn_adjustedExp_T
     : {{1'd0}, addRecFN_io_a_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _addRecFN_io_a_rawIn_adjustedExp_T_2 = addRecFN_io_a_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_1 = {{6'd0}, _addRecFN_io_a_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _addRecFN_io_a_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_1; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_2 = {{1'd0}, _addRecFN_io_a_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] addRecFN_io_a_rawIn_adjustedExp = _addRecFN_io_a_rawIn_adjustedExp_T_1 + _GEN_2; // @[rawFloatFromFN.scala 57:9]
  wire  addRecFN_io_a_rawIn_isZero = addRecFN_io_a_rawIn_isZeroExpIn & addRecFN_io_a_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  addRecFN_io_a_rawIn_isSpecial = addRecFN_io_a_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  addRecFN_io_a_rawIn__isNaN = addRecFN_io_a_rawIn_isSpecial & ~addRecFN_io_a_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] addRecFN_io_a_rawIn__sExp = {1'b0,$signed(addRecFN_io_a_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _addRecFN_io_a_rawIn_out_sig_T = ~addRecFN_io_a_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _addRecFN_io_a_rawIn_out_sig_T_2 = addRecFN_io_a_rawIn_isZeroExpIn ? addRecFN_io_a_rawIn_subnormFract :
    addRecFN_io_a_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] addRecFN_io_a_rawIn__sig = {1'h0,_addRecFN_io_a_rawIn_out_sig_T,_addRecFN_io_a_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _addRecFN_io_a_T_1 = addRecFN_io_a_rawIn_isZero ? 3'h0 : addRecFN_io_a_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_3 = {{2'd0}, addRecFN_io_a_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _addRecFN_io_a_T_3 = _addRecFN_io_a_T_1 | _GEN_3; // @[recFNFromFN.scala 48:76]
  wire [9:0] _addRecFN_io_a_T_6 = {addRecFN_io_a_rawIn_sign,_addRecFN_io_a_T_3,addRecFN_io_a_rawIn__sExp[5:0]}; // @[recFNFromFN.scala 49:45]
  wire  addRecFN_io_b_rawIn_sign = b[31]; // @[rawFloatFromFN.scala 44:18]
  wire [7:0] addRecFN_io_b_rawIn_expIn = b[30:23]; // @[rawFloatFromFN.scala 45:19]
  wire [22:0] addRecFN_io_b_rawIn_fractIn = b[22:0]; // @[rawFloatFromFN.scala 46:21]
  wire  addRecFN_io_b_rawIn_isZeroExpIn = addRecFN_io_b_rawIn_expIn == 8'h0; // @[rawFloatFromFN.scala 48:30]
  wire  addRecFN_io_b_rawIn_isZeroFractIn = addRecFN_io_b_rawIn_fractIn == 23'h0; // @[rawFloatFromFN.scala 49:34]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_23 = addRecFN_io_b_rawIn_fractIn[1] ? 5'h15 : 5'h16; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_24 = addRecFN_io_b_rawIn_fractIn[2] ? 5'h14 :
    _addRecFN_io_b_rawIn_normDist_T_23; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_25 = addRecFN_io_b_rawIn_fractIn[3] ? 5'h13 :
    _addRecFN_io_b_rawIn_normDist_T_24; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_26 = addRecFN_io_b_rawIn_fractIn[4] ? 5'h12 :
    _addRecFN_io_b_rawIn_normDist_T_25; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_27 = addRecFN_io_b_rawIn_fractIn[5] ? 5'h11 :
    _addRecFN_io_b_rawIn_normDist_T_26; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_28 = addRecFN_io_b_rawIn_fractIn[6] ? 5'h10 :
    _addRecFN_io_b_rawIn_normDist_T_27; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_29 = addRecFN_io_b_rawIn_fractIn[7] ? 5'hf :
    _addRecFN_io_b_rawIn_normDist_T_28; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_30 = addRecFN_io_b_rawIn_fractIn[8] ? 5'he :
    _addRecFN_io_b_rawIn_normDist_T_29; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_31 = addRecFN_io_b_rawIn_fractIn[9] ? 5'hd :
    _addRecFN_io_b_rawIn_normDist_T_30; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_32 = addRecFN_io_b_rawIn_fractIn[10] ? 5'hc :
    _addRecFN_io_b_rawIn_normDist_T_31; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_33 = addRecFN_io_b_rawIn_fractIn[11] ? 5'hb :
    _addRecFN_io_b_rawIn_normDist_T_32; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_34 = addRecFN_io_b_rawIn_fractIn[12] ? 5'ha :
    _addRecFN_io_b_rawIn_normDist_T_33; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_35 = addRecFN_io_b_rawIn_fractIn[13] ? 5'h9 :
    _addRecFN_io_b_rawIn_normDist_T_34; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_36 = addRecFN_io_b_rawIn_fractIn[14] ? 5'h8 :
    _addRecFN_io_b_rawIn_normDist_T_35; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_37 = addRecFN_io_b_rawIn_fractIn[15] ? 5'h7 :
    _addRecFN_io_b_rawIn_normDist_T_36; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_38 = addRecFN_io_b_rawIn_fractIn[16] ? 5'h6 :
    _addRecFN_io_b_rawIn_normDist_T_37; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_39 = addRecFN_io_b_rawIn_fractIn[17] ? 5'h5 :
    _addRecFN_io_b_rawIn_normDist_T_38; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_40 = addRecFN_io_b_rawIn_fractIn[18] ? 5'h4 :
    _addRecFN_io_b_rawIn_normDist_T_39; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_41 = addRecFN_io_b_rawIn_fractIn[19] ? 5'h3 :
    _addRecFN_io_b_rawIn_normDist_T_40; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_42 = addRecFN_io_b_rawIn_fractIn[20] ? 5'h2 :
    _addRecFN_io_b_rawIn_normDist_T_41; // @[Mux.scala 47:70]
  wire [4:0] _addRecFN_io_b_rawIn_normDist_T_43 = addRecFN_io_b_rawIn_fractIn[21] ? 5'h1 :
    _addRecFN_io_b_rawIn_normDist_T_42; // @[Mux.scala 47:70]
  wire [4:0] addRecFN_io_b_rawIn_normDist = addRecFN_io_b_rawIn_fractIn[22] ? 5'h0 : _addRecFN_io_b_rawIn_normDist_T_43; // @[Mux.scala 47:70]
  wire [53:0] _GEN_9 = {{31'd0}, addRecFN_io_b_rawIn_fractIn}; // @[rawFloatFromFN.scala 52:33]
  wire [53:0] _addRecFN_io_b_rawIn_subnormFract_T = _GEN_9 << addRecFN_io_b_rawIn_normDist; // @[rawFloatFromFN.scala 52:33]
  wire [22:0] addRecFN_io_b_rawIn_subnormFract = {_addRecFN_io_b_rawIn_subnormFract_T[21:0], 1'h0}; // @[rawFloatFromFN.scala 52:64]
  wire [8:0] _GEN_4 = {{4'd0}, addRecFN_io_b_rawIn_normDist}; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _addRecFN_io_b_rawIn_adjustedExp_T = _GEN_4 ^ 9'h1ff; // @[rawFloatFromFN.scala 55:18]
  wire [8:0] _addRecFN_io_b_rawIn_adjustedExp_T_1 = addRecFN_io_b_rawIn_isZeroExpIn ? _addRecFN_io_b_rawIn_adjustedExp_T
     : {{1'd0}, addRecFN_io_b_rawIn_expIn}; // @[rawFloatFromFN.scala 54:10]
  wire [1:0] _addRecFN_io_b_rawIn_adjustedExp_T_2 = addRecFN_io_b_rawIn_isZeroExpIn ? 2'h2 : 2'h1; // @[rawFloatFromFN.scala 58:14]
  wire [7:0] _GEN_5 = {{6'd0}, _addRecFN_io_b_rawIn_adjustedExp_T_2}; // @[rawFloatFromFN.scala 58:9]
  wire [7:0] _addRecFN_io_b_rawIn_adjustedExp_T_3 = 8'h80 | _GEN_5; // @[rawFloatFromFN.scala 58:9]
  wire [8:0] _GEN_6 = {{1'd0}, _addRecFN_io_b_rawIn_adjustedExp_T_3}; // @[rawFloatFromFN.scala 57:9]
  wire [8:0] addRecFN_io_b_rawIn_adjustedExp = _addRecFN_io_b_rawIn_adjustedExp_T_1 + _GEN_6; // @[rawFloatFromFN.scala 57:9]
  wire  addRecFN_io_b_rawIn_isZero = addRecFN_io_b_rawIn_isZeroExpIn & addRecFN_io_b_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 60:30]
  wire  addRecFN_io_b_rawIn_isSpecial = addRecFN_io_b_rawIn_adjustedExp[8:7] == 2'h3; // @[rawFloatFromFN.scala 61:57]
  wire  addRecFN_io_b_rawIn__isNaN = addRecFN_io_b_rawIn_isSpecial & ~addRecFN_io_b_rawIn_isZeroFractIn; // @[rawFloatFromFN.scala 64:28]
  wire [9:0] addRecFN_io_b_rawIn__sExp = {1'b0,$signed(addRecFN_io_b_rawIn_adjustedExp)}; // @[rawFloatFromFN.scala 68:42]
  wire  _addRecFN_io_b_rawIn_out_sig_T = ~addRecFN_io_b_rawIn_isZero; // @[rawFloatFromFN.scala 70:19]
  wire [22:0] _addRecFN_io_b_rawIn_out_sig_T_2 = addRecFN_io_b_rawIn_isZeroExpIn ? addRecFN_io_b_rawIn_subnormFract :
    addRecFN_io_b_rawIn_fractIn; // @[rawFloatFromFN.scala 70:33]
  wire [24:0] addRecFN_io_b_rawIn__sig = {1'h0,_addRecFN_io_b_rawIn_out_sig_T,_addRecFN_io_b_rawIn_out_sig_T_2}; // @[rawFloatFromFN.scala 70:27]
  wire [2:0] _addRecFN_io_b_T_1 = addRecFN_io_b_rawIn_isZero ? 3'h0 : addRecFN_io_b_rawIn__sExp[8:6]; // @[recFNFromFN.scala 48:15]
  wire [2:0] _GEN_7 = {{2'd0}, addRecFN_io_b_rawIn__isNaN}; // @[recFNFromFN.scala 48:76]
  wire [2:0] _addRecFN_io_b_T_3 = _addRecFN_io_b_T_1 | _GEN_7; // @[recFNFromFN.scala 48:76]
  wire [9:0] _addRecFN_io_b_T_6 = {addRecFN_io_b_rawIn_sign,_addRecFN_io_b_T_3,addRecFN_io_b_rawIn__sExp[5:0]}; // @[recFNFromFN.scala 49:45]
  wire [8:0] out_rawIn_exp = addRecFN_io_out[31:23]; // @[rawFloatFromRecFN.scala 51:21]
  wire  out_rawIn_isZero = out_rawIn_exp[8:6] == 3'h0; // @[rawFloatFromRecFN.scala 52:53]
  wire  out_rawIn_isSpecial = out_rawIn_exp[8:7] == 2'h3; // @[rawFloatFromRecFN.scala 53:53]
  wire  out_rawIn__isNaN = out_rawIn_isSpecial & out_rawIn_exp[6]; // @[rawFloatFromRecFN.scala 56:33]
  wire  out_rawIn__isInf = out_rawIn_isSpecial & ~out_rawIn_exp[6]; // @[rawFloatFromRecFN.scala 57:33]
  wire  out_rawIn__sign = addRecFN_io_out[32]; // @[rawFloatFromRecFN.scala 59:25]
  wire [9:0] out_rawIn__sExp = {1'b0,$signed(out_rawIn_exp)}; // @[rawFloatFromRecFN.scala 60:27]
  wire  _out_rawIn_out_sig_T = ~out_rawIn_isZero; // @[rawFloatFromRecFN.scala 61:35]
  wire [24:0] out_rawIn__sig = {1'h0,_out_rawIn_out_sig_T,addRecFN_io_out[22:0]}; // @[rawFloatFromRecFN.scala 61:44]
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
  AddRecFN addRecFN ( // @[FP32FPU.scala 43:34]
    .io_subOp(addRecFN_io_subOp),
    .io_a(addRecFN_io_a),
    .io_b(addRecFN_io_b),
    .io_roundingMode(addRecFN_io_roundingMode),
    .io_detectTininess(addRecFN_io_detectTininess),
    .io_out(addRecFN_io_out),
    .io_exceptionFlags(addRecFN_io_exceptionFlags)
  );
  assign out = {out_hi,out_fractOut}; // @[Cat.scala 33:92]
  assign exceptionFlags = addRecFN_io_exceptionFlags; // @[FP32FPU.scala 51:20]
  assign addRecFN_io_subOp = 1'h1; // @[FP32FPU.scala 44:23]
  assign addRecFN_io_a = {_addRecFN_io_a_T_6,addRecFN_io_a_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign addRecFN_io_b = {_addRecFN_io_b_T_6,addRecFN_io_b_rawIn__sig[22:0]}; // @[recFNFromFN.scala 50:41]
  assign addRecFN_io_roundingMode = roundingMode; // @[FP32FPU.scala 47:30]
  assign addRecFN_io_detectTininess = detectTininess; // @[FP32FPU.scala 48:32]
endmodule
