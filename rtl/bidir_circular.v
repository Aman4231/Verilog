module bidir_circular(rst,clk,mode,data_in,data_out); // circular bidirectional register
input rst,clk,mode;
input [3:0] data_in;
output reg [3:0] data_out;

always @(posedge clk)
begin
    if (rst)
        data_out <= 4'b0;
    else if (mode)
        data_out <= {data_out[0], data_out[3:1]};
    else
        data_out <= {data_out[2:0], data_out[3]};
end

endmodule
