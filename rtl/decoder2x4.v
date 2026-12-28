module decoder2x4(d1,d2,y1,y2,y3,y4);
input d1,d2;
output y1,y2,y3,y4;

assign y1 = ~d1 & ~d2;
assign y2 = ~d1 & d2;
assign y3 = d1 & ~d2;
assign y4 = d1 & d2;

endmodule
