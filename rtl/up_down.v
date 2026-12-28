module up_down(clk,rst,count,mode);
input clk,rst,mode;
output reg [1:0] count;

always @(posedge clk)
begin
    if (rst)
        count <= 2'b0;
    else if (mode)
    begin
        if (count == 3)
            count <= 0;
        else
            count <= count + 1'b1;
    end
    else
    begin
        if (count == 0)
            count <= 3;
        else
            count <= count - 1'b1;
    end
end

endmodule
