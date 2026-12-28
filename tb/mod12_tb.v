module mod12_tb();
wire [3:0] count;
reg clk,rst,mode;
integer i;

mod12 DUT (clk,rst,mode,count);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b mode=%b | count=%b", $time, clk, rst, mode, count);
    for (i = 0; i < 16; i = i + 1)
    begin
        {rst,mode} = i[1:0];
        #10;
        $display("rst=%b mode=%b | count=%b", rst, mode, count);
    end
    $display("Mod-12 Counter simulation completed");
    $finish;
end

endmodule
