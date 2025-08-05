module ALU_tb();

reg [31:0] in1, in2;
reg [3:0] acl;
wire [31:0] out;
wire zero;

ALU dut(.in1(in1), .in2(in2), .acl(acl), .out(out), .zero(zero));

initial begin
  $monitor("in1 = %h, in2 = %h, acl = %b, out = %h, zero = %b", in1, in2, acl, out, zero);
  
  in1 = 32'h0f0f0f0f;
  in2 = 32'h00ff00ff;
  acl = 4'b0000;
  #10; 
  acl = 4'b0001;
  #10;

  in1 = 15; in2 = 27;
  acl = 4'b0010;
  #10;

  in1 = 50; in2 = 20;
  acl = 4'b0100;
  #10;

  in2 = 15; in1 = 20;
  acl = 4'b1000;
  #10;

  in1 = 32'h0000000f;
  in2 = 2;
  acl = 4'b0011;
  #10;

  in1 = 32'h000000f0;
  in2 = 4;
  acl = 4'b0101;
  #10;

  in1 = 6; in2 = 7; 
  acl = 4'b0110;
  #10;

  in1 = 32'h0f0f0f0f;
  in2 = 32'h00ff00ff;
  acl = 4'b0111;
  #10;
end

initial begin 
  $dumpfile("dump.vcd"); 
  $dumpvars;
end

endmodule
