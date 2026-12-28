module half_sub(a,b,borrow,count);
input a,b;
output borrow,count;

assign count = a^b;
assign borrow = ~a&b;

endmodule
