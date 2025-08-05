module Single_Cycle_Top_tb();
  reg clk = 1'b1, rst;

  Single_Cycle_Top Single_Cycle_Top(.clk(clk), .rst(rst));

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0);
  end

  always #5 clk = ~clk;

  initial begin
    rst <= 1'b0;
    #10;
    rst <= 1'b1;
    #100;
    $finish;
  end

endmodule
