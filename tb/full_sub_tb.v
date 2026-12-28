module full_sub_tb();
reg a,b,borrowin;
wire borrowout,count;
integer i;

full_sub DUT (a,b,borrowin,borrowout,count);

initial
begin
    $monitor("Time=%0t | a=%b b=%b borrowin=%b | count=%b borrowout=%b", $time, a, b, borrowin, count, borrowout);
    for (i = 0; i < 8; i = i + 1)
    begin
        {a,b,borrowin} = i[2:0];
        #10;
        $display("a=%b b=%b borrowin=%b | count=%b borrowout=%b", a, b, borrowin, count, borrowout);
    end
    $display("Full Subtractor simulation completed");
    $finish;
end
endmodule
