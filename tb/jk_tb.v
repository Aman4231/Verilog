module jk_tb();
wire q;
reg j,k,clk;
integer i;

jk DUT (j,k,clk,q);
always #5 clk = ~clk;

initial
begin
    clk = 0;
    $monitor("Time=%0t | clk=%b j=%b k=%b | q=%b", $time, clk, j, k, q);
    for (i = 0; i < 8; i = i + 1)
    begin
        {j,k} = i[1:0];
        #10;
        $display("j=%b k=%b | q=%b", j, k, q);
    end
    $display("JK Flip-Flop simulation completed");
    $finish;
end
endmodule
