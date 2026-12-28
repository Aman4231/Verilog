module encoder4x2(d1,d2,d3,d4,y1,y2);
input d1,d2,d3,d4;
output y1,y2;

assign y1 = d1|d3;
assign y2 = d2|d3;

endmodule
