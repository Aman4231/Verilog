module full_sub(a,b,borrowin,borrowout,count);
input a,b,borrowin;
output borrowout,count;

assign count = a^b^borrowin;
assign borrowout = (~a&b)|(~a&borrowin)|(b&borrowin);

endmodule
