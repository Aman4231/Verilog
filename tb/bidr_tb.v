module bidr_tb();
wire [3:0] data_out;
reg rst,clk,mode,load;
reg [3:0] data_in;
integer i;

bidir DUT (rst,clk,mode,load,data_in,data_out);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b rst=%b load=%b mode=%b data_in=%b | data_out=%b", $time, clk, rst, load, mode, data_in, data_out);
    for (i = 0; i < 128; i = i + 1)
    begin
        {rst,load,mode,data_in} = i[6:0];
        #10;
        $display("rst=%b load=%b mode=%b data_in=%b | data_out=%b", rst, load, mode, data_in, data_out);
    end
    $display("Bidirectional Register simulation completed");
    $finish;
end

endmodule
