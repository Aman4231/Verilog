module priority_encoder4x2(d1,d2,d3,d4,y1,y2,valid);
input d1,d2,d3,d4;
output reg y1,y2;
output reg valid;

always @(*) begin
    casez ({d4,d3,d2,d1})
        4'b1???: begin y1=1; y2=1; valid=1; end
        4'b01??: begin y1=1; y2=0; valid=1; end
        4'b001?: begin y1=0; y2=1; valid=1; end
        4'b0001: begin y1=0; y2=0; valid=1; end
        default: begin y1=0; y2=0; valid=0; end
    endcase
end
endmodule
