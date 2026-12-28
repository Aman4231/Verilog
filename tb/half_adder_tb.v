module half_adder_tb();
reg a,b;
wire sum,carry;
integer i;

half_adder DUT (a,b,carry,sum);

initial
begin
    $monitor("Time=%0t | a=%b b=%b | sum=%b carry=%b", $time, a, b, sum, carry);
    for (i = 0; i < 4; i = i + 1)
    begin
        {a,b} = i[1:0];
        #10;
        $display("a=%b b=%b | sum=%b carry=%b", a, b, sum, carry);
    end
    $display("Half Adder simulation completed");
    $finish;
end
endmodule
