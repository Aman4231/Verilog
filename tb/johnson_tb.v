module johnson_tb();
wire [3:0] data_out;
reg clk,rst;
integer i;

johnson DUT (rst,clk,data_out);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b | data_out=%b", $time, clk, rst, data_out);
    for (i = 0; i < 8; i = i + 1)
    begin
        rst = (i == 0);
        #10;
        $display("rst=%b | data_out=%b", rst, data_out);
    end
    $display("Johnson Counter simulation completed");
    $finish;
end
endmodule
