module full_adder_tb();
reg a,b,cin;
wire cout,sum;
integer i;

full_adder DUT (a,b,cin,cout,sum);

initial
begin
    $monitor("Time=%0t | a=%b b=%b cin=%b | sum=%b cout=%b", $time, a, b, cin, sum, cout);
    for (i = 0; i < 8; i = i + 1)
    begin
        {a,b,cin} = i[2:0];
        #10;
        $display("a=%b b=%b cin=%b | sum=%b cout=%b", a, b, cin, sum, cout);
    end
    $display("Full Adder simulation completed");
    $finish;
end
endmodule
