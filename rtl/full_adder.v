module full_adder (a,b,cin,cout,sum);
input a,b;
input cin;
output cout,sum;

assign sum = a^b^cin;
assign cout = (a&b)|(a&cin)|(b&cin);

endmodule
