`timescale 1ns / 1ps
module toUpper_tb;

  reg  [7:0] in;
  wire [7:0] out;

  toUpper dut (.in(in), .out(out));

  // === Generate VCD file for GTKWave ===
  initial begin
    $dumpfile("toUpper.vcd");
    $dumpvars(0, toUpper_tb);
  end

  // === Console display for verification ===
  initial begin
    $monitor("%t ns  in=%h (%0s)  out=%h (%0s)", $time, in, in, out, out);
  end

  // === EXACT 26 ns delay between test cases ===
  initial begin
    in = 8'd40;   #26;  // '('
    in = 8'd72;   #26;  // 'H'
    in = 8'd183;  #26;  // ·
    in = 8'd131;  #26;  // ƒ
    in = 8'd124;  #26;  // '|'
    in = 8'd20;   #26;  // DC4
    in = 8'd235;  #26;  // ë
    in = 8'd97;   #26;  // 'a' -> 'A'
    in = 8'd65;   #26;  // 'A'
    in = 8'd122;  #26;  // 'z' -> 'Z'
    in = 8'd71;   #26;  // 'G'
    in = 8'd109;  #26;  // 'm' -> 'M'
    in = 8'd146;  #26;  // ’
    in = 8'd48;   #26;  // '0'
    in = 8'd207;  #26;  // Ï
    in = 8'd58;   #26;  // ':'
    in = 8'd123;  #26;  // '{'
    in = 8'd148;  #26;  // ”
    in = 8'd127;  #26;  // DEL
    #52;
    $finish;
  end

endmodule


