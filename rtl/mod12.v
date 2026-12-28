module mod12(clk,rst,mode,count);
input clk,rst,mode;
output reg [3:0] count;

always @(posedge clk)
begin
    if (rst)
        count <= 0;
    else if (mode)
    begin
        if (count == 11)
            count <= 0;
        else
            count <= count + 1'b1;
    end
    else
    begin
        if (count == 0)
            count <= 11;
        else
            count <= count - 1'b1;
    end
end

endmodule
