module tff_dut();
wire q;
reg t,clk;
integer i;

tff DUT (t,clk,q);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b t=%b | q=%b", $time, clk, t, q);
    for (i = 0; i < 2; i = i + 1)
    begin
        t = i[0];
        #10;
        $display("t=%b | q=%b", t, q);
    end
    $display("T Flip-Flop simulation completed");
    $finish;
end
endmodule
