module siso_tb();
wire data_out;
reg data_in;
reg clk,rst;
integer i;

always #5 clk = ~clk;

siso DUT (data_in,clk,rst,data_out);

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b data_in=%b | data_out=%b", $time, clk, rst, data_in, data_out);
    for (i = 0; i < 8; i = i + 1)
    begin
        {rst,data_in} = i[1:0];
        #10;
        $display("rst=%b data_in=%b | data_out=%b", rst, data_in, data_out);
    end
    $display("SISO simulation completed");
    $finish;
end
endmodule
