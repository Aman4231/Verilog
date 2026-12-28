module comparator_tb();
wire g,e,l;
reg a,b;
integer i;

comparator DUT (a,b,g,e,l);

initial
begin
    $monitor("Time=%0t | a=%b b=%b | g=%b e=%b l=%b", $time, a, b, g, e, l);
    for (i = 0; i < 4; i = i + 1)
    begin
        {a,b} = i[1:0];
        #10;
        $display("a=%b b=%b | g=%b e=%b l=%b", a, b, g, e, l);
    end
    $display("Comparator simulation completed");
    $finish;
end
endmodule
