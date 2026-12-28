module sr_tb();
wire q;
reg clk,s,r;
integer i;

sr DUT (s,r,clk,q);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b s=%b r=%b | q=%b", $time, clk, s, r, q);
    for (i = 0; i < 4; i = i + 1)
    begin
        {s,r} = i[1:0];
        #10;
        $display("s=%b r=%b | q=%b", s, r, q);
    end
    $display("SR Flip-Flop simulation completed");
    $finish;
end

endmodule
