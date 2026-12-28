module ripple_4bit_tb();
reg [3:0] a,b;
reg cin;
wire [3:0] sum;
wire cout;
integer i;

ripple_4bit DUT (.a(a),.b(b),.cin(cin),.cout(cout),.sum(sum));

initial
begin
    $monitor("Time=%0t | a=%b b=%b cin=%b | sum=%b cout=%b", $time, a, b, cin, sum, cout);
    for (i = 0; i < 512; i = i + 1)
    begin
        {a,b,cin} = i[8:0];
        #10;
        $display("a=%b b=%b cin=%b | sum=%b cout=%b", a, b, cin, sum, cout);
    end
    $display("4-bit Ripple Adder simulation completed");
    $finish;
end
endmodule
