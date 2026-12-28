module mux2X1(d1,d2,s,y);
input d1,d2,s;
output y;

assign y = s ? d2 : d1;

endmodule
