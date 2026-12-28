module sub_adder_tb();

reg [3:0] a,b;
reg mode;

wire [3:0] sum;
wire cout;

integer i;

sub_adder DUT (
    .a(a),
    .b(b),
    .cin(mode),
    .sum(sum),
    .cout(cout),
    .mode(mode)
);

initial
begin
    $monitor("Time=%0t | A=%b B=%b Mode=%b | Sum=%b Cout=%b", $time, a, b, mode, sum, cout);
    for (i = 0; i < 512; i = i + 1)
    begin
        {a,b,mode} = i[8:0];
        #10;
        $display("A=%b B=%b Mode=%b | Sum=%b Cout=%b",
                  a,b,mode,sum,cout);
    end

    $display("Simulation completed");
    $finish;
end

endmodule
