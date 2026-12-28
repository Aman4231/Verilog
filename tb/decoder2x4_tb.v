module decoder2x4_tb();
reg d1,d2;
wire y1,y2,y3,y4;
integer i;

decoder2x4 DUT (d1,d2,y1,y2,y3,y4);

initial
begin
    $monitor("Time=%0t | d1=%b d2=%b | y1=%b y2=%b y3=%b y4=%b", $time, d1, d2, y1, y2, y3, y4);
    for (i = 0; i < 4; i = i + 1)
    begin
        {d1,d2} = i[1:0];
        #10;
        $display("d1=%b d2=%b | y1=%b y2=%b y3=%b y4=%b", d1, d2, y1, y2, y3, y4);
    end
    $display("Decoder 2x4 simulation completed");
    $finish;
end
endmodule
