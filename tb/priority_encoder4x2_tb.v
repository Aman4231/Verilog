module priority_encoder4x2_tb();
reg d0,d1,d2,d3;
wire y1,y2;
wire valid;
integer i;

priority_encoder4x2 DUT (d0,d1,d2,d3,y1,y2,valid);

initial
begin
    $monitor("Time=%0t | d0=%b d1=%b d2=%b d3=%b | y1=%b y2=%b valid=%b", $time, d0, d1, d2, d3, y1, y2, valid);
    for (i = 0; i < 16; i = i + 1)
    begin
        {d0,d1,d2,d3} = i[3:0];
        #10;
        $display("d0=%b d1=%b d2=%b d3=%b | y1=%b y2=%b valid=%b", d0, d1, d2, d3, y1, y2, valid);
    end
    $display("Priority Encoder 4x2 simulation completed");
    $finish;
end
endmodule
