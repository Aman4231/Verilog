module johnson(rst,clk,data_out);
input rst,clk;
output reg [3:0] data_out;

always @(posedge clk)
begin
    if (rst)
        data_out <= 4'b0;
    else
        data_out <= {~data_out[0], data_out[3:1]};
end

endmodule
