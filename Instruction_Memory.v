module Instruction_Memory(
  input rst,
  input [31:0]A,
  output [31:0]RD 
);

  reg [31:0] mem [1023:0]; //4kb

  assign RD = (rst == 1'b0) ? 32'd0 : mem[A[31:2]];

  initial begin
    mem[0] = 32'h00022283; //1)lw x5, 0(x4)
    mem[1] = 32'h0001a303; //2)lw x6, 0(x3)
    mem[2] = 32'h006283b3; //3)add x7, x5, x6
    mem[3] = 32'h40530433; //4)sub x8, x6, x5
    mem[4] = 32'h0062f4b3; //5)and x9, x5, x6
    mem[5] = 32'h0062e533; //6)or x10, x5, x6
    mem[6] = 32'h00a4a5b3; //7)slt x11, x9, x10
    mem[7] = 32'h00952633; //8)slt x12, x10, x9
    mem[8] = 32'h008386b3; //9)add x13, x7, x8
    mem[9] = 32'h00d12023; //10)sw x13, 0(x2)
    //$readmemh("memfile.hex", mem);
  end

endmodule
