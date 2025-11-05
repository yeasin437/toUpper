`timescale 1ns / 1ps
// Gate-level toUpper(): flip bit-5 for lowercase ASCII a..z; others pass through.
// Delays per policy: NOT #5, AND/OR #10, BUF #4.

module toUpper (
  input  [7:0] in,
  output [7:0] out
);
  
  wire A7 = in[7], A6 = in[6], A5 = in[5], A4 = in[4];
  wire A3 = in[3], A2 = in[2], A1 = in[1], A0 = in[0];

  // Complements (NOT #5)
  wire nA7, nA6, nA4, nA3, nA2, nA1, nA0;
  not #5 N7(nA7, A7);
  not #5 N6(nA6, A6);
  not #5 N4(nA4, A4);
  not #5 N3(nA3, A3);
  not #5 N2(nA2, A2);
  not #5 N1(nA1, A1);
  not #5 N0(nA0, A0);

  // Minimized SOP for output bit-5 (K-map expression):
  // out5 = A7A5
  //      + A7'A6'A5
  //      + A7'A6A5A4A3A2
  //      + A7'A5A4'A3'A2'A1'A0'
  //      + A7'A6A5A4A3A2'A1A0
  wire t1, t2, t3, t4, t5;

  and #10 T1(t1, A7, A5);
  and #10 T2(t2, nA7, nA6, A5);
  and #10 T3(t3, nA7, A6, A5, A4, A3, A2);
  and #10 T4(t4, nA7, A5, nA4, nA3, nA2, nA1, nA0);
  and #10 T5(t5, nA7, A6, A5, A4, A3, nA2, A1, A0);

  // Final OR drives out[5] directly (worst-case ≈ 5 + 10 + 10 = 25 ns)
  or  #10 O5(out[5], t1, t2, t3, t4, t5);

  // Pass-through for the other bits (BUF #4)
  buf #4 B7(out[7], in[7]);
  buf #4 B6(out[6], in[6]);
  buf #4 B4(out[4], in[4]);
  buf #4 B3(out[3], in[3]);
  buf #4 B2(out[2], in[2]);
  buf #4 B1(out[1], in[1]);
  buf #4 B0(out[0], in[0]);
endmodule
