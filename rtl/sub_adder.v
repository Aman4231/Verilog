module sub_adder(a,b,cin,sum,cout,mode);
input [3:0] a,b;
input cin;
input mode;
output [3:0] sum;
output cout;

wire [3:0] b_x;
wire c1,c2,c3;

assign b_x = b^{4{mode}};

full_adder fa0 (.a(a[0]),.b(b_x[0]),.cin(mode),.sum(sum[0]),.cout(c1));
full_adder fa1 (.a(a[1]),.b(b_x[1]),.cin(c1),.sum(sum[1]),.cout(c2));
full_adder fa2 (.a(a[2]),.b(b_x[2]),.cin(c2),.sum(sum[2]),.cout(c3));
full_adder fa3 (.a(a[3]),.b(b_x[3]),.cin(c3),.sum(sum[3]),.cout(cout));

endmodule
