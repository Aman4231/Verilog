module mux2X1_tb();
wire y;
reg d1,d2,s;
integer i;

mux2X1 DUT (d1,d2,s,y);

initial
begin
    $monitor("Time=%0t | d1=%b d2=%b s=%b | y=%b", $time, d1, d2, s, y);
    for (i = 0; i < 8; i = i + 1)
    begin
        {d1,d2,s} = i[2:0];
        #10;
        $display("d1=%b d2=%b s=%b | y=%b", d1, d2, s, y);
    end
    $display("Mux 2x1 simulation completed");
    $finish;
end
endmodule
