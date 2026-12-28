module piso_tb();
wire data_out;
reg [3:0] data_in;
reg clk,rst,load;
integer i;

piso DUT (clk,rst,data_in,load,data_out);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b load=%b data_in=%b | data_out=%b", $time, clk, rst, load, data_in, data_out);
    for (i = 0; i < 64; i = i + 1)
    begin
        {rst,load,data_in} = i[5:0];
        #10;
        $display("rst=%b load=%b data_in=%b | data_out=%b", rst, load, data_in, data_out);
    end
    $display("PISO simulation completed");
    $finish;
end
endmodule
