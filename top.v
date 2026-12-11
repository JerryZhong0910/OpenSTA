module top (input clk, output q);
  PULSE_CHECK u (.CLK(clk), .Q(q));
endmodule
