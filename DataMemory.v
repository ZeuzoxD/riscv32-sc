module DataMemory(
  input clk, rst, WE,
  input [31:0] A, WD,
  output [31:0] RD
);

  reg [31:0] mem [1023:0];

  always @(posedge clk) begin
    if(WE) 
      mem[A] <= WD;
  end

  assign RD = (WE == 1'b0) ? mem[A] : 32'd0;

  initial begin
    mem[14] = 32'h00000002; //1) WD will show 2 
    mem[15] = 32'h00000003; //2) WD will show 3 
  end
endmodule

