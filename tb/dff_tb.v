module dff_tb();
wire q;
reg clk,d;
integer i;

dff DUT (d,clk,q);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b d=%b | q=%b", $time, clk, d, q);
    for (i = 0; i < 2; i = i + 1)
    begin
        d = i[0];
        #10;
        $display("d=%b | q=%b", d, q);
    end
    $display("D Flip-Flop simulation completed");
    $finish;
end

endmodule
