module bidir(rst,clk,mode,load,data_in,data_out); // loadable bidirectional register
input rst,clk,mode,load;
input [3:0] data_in;
output reg [3:0] data_out;

always @(posedge clk)
begin
    if (rst)
        data_out <= 4'b0;
    else if (load)
        data_out <= data_in;
    else if (mode)
        data_out <= {1'b0, data_out[3:1]};
    else
        data_out <= {data_out[2:0], 1'b0};
end

endmodule
