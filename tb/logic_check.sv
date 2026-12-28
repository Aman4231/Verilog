`timescale 1ns/1ps
module logic_check;
    logic a,b,c;
    wire carry,sum,y,gt,eq,lt;
    full_adder adder(a,b,c,carry,sum);
    comparator cmp(a,b,gt,eq,lt);
    mux2X1 mux(a,b,c,y);
    initial begin
        for(int v=0;v<8;v++) begin
            {a,b,c}=v;
            #1;
            if ({carry,sum} !== (a+b+c+0)) $fatal(1,"Adder vector %d",v);
            if (y !== (c ? b : a)) $fatal(1,"Mux vector %d",v);
            if ({gt,eq,lt} !== {a>b,a==b,a<b}) $fatal(1,"Comparator vector %d",v);
        end
        $display("DONE: 24 PASSED, 0 FAILED");
        $finish;
    end
endmodule
