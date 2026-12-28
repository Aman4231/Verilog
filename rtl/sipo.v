module sipo(data_in,data_out,clk,rst);
input clk,rst;
input data_in;
output [3:0] data_out;
reg [3:0] temp;

always @(posedge clk)
begin
    if (rst)
        temp <= 4'b0;
    else
        temp <= {temp[2:0], data_in};
end

assign data_out = temp;

endmodule
