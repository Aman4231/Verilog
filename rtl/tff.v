module tff(t,clk,q);
input clk,t;
output reg q;

always @(posedge clk)
    case (t)
        1'b0: q <= q;
        1'b1: q <= ~q;
    endcase

endmodule
