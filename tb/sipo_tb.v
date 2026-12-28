module sipo_tb();
wire [3:0] data_out;
reg clk,rst;
reg data_in;
integer i;

sipo DUT (data_in,data_out,clk,rst);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b data_in=%b | data_out=%b", $time, clk, rst, data_in, data_out);
    for (i = 0; i < 4; i = i + 1)
    begin
        {rst,data_in} = i[1:0];
        #10;
        $display("rst=%b data_in=%b | data_out=%b", rst, data_in, data_out);
    end
    $display("SIPO simulation completed");
    $finish;
end
endmodule
