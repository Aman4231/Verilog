module piso(clk,rst,data_in,load,data_out);
input clk,rst,load;
input [3:0] data_in;
output data_out;

reg [3:0] temp;

always @(posedge clk)
begin
    if (rst)
        temp <= 4'b0;
    else if (load)
        temp <= data_in;
    else
        temp <= {temp[2:0], 1'b0};
end

assign data_out = temp[3];

endmodule
