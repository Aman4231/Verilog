module half_sub_tb();
reg a,b;
wire borrow,count;
integer i;

half_sub DUT (a,b,borrow,count);

initial
begin
    $monitor("Time=%0t | a=%b b=%b | count=%b borrow=%b", $time, a, b, count, borrow);
    for (i = 0; i < 4; i = i + 1)
    begin
        {a,b} = i[1:0];
        #10;
        $display("a=%b b=%b | count=%b borrow=%b", a, b, count, borrow);
    end
    $display("Half Subtractor simulation completed");
    $finish;
end
endmodule
