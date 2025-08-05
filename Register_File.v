module Register_File(
  input clk, rst, WE3,
  input [4:0]A1, A2, A3,
  input [31:0]WD3,
  output [31:0]RD1, RD2
);

  reg [31:0] Register [31:0];

  always @(posedge clk) begin
    if(WE3)
      Register[A3] <= WD3;
  end

  assign RD1 = (~rst) ? 32'd0 : Register[A1];
  assign RD2 = (~rst) ? 32'd0 : Register[A2];

  initial begin
    Register[0] = 32'h00000000;
    Register[2] = 32'h0000000A; //10 sw
    Register[3] = 32'h0000000F; //2) x5 has 0xF
    Register[4] = 32'h0000000E; //1) x4 has 0xE
    //Register[5] = 32'h00000003;
    //Register[6] = 32'h0000000A;
  end

endmodule
