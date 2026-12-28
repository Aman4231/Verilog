module up_down_tb();
wire [1:0] count;
reg clk,rst,mode;
integer i;

up_down DUT (clk,rst,count,mode);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b mode=%b | count=%b", $time, clk, rst, mode, count);
    for (i = 0; i < 8; i = i + 1)
    begin
        {rst,mode} = i[1:0];
        #10;
        $display("rst=%b mode=%b | count=%b", rst, mode, count);
    end
    $display("Up-Down Counter simulation completed");
    $finish;
end

endmodule
