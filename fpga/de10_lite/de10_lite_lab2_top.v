module de10_lite_lab2_top (
    input  wire        MAX10_CLK1_50,
    input  wire [1:0]  KEY,
    input  wire [9:0]  SW,
    output wire [9:0]  LEDR,
    output wire [7:0]  HEX0,
    output wire [7:0]  HEX1,
    output wire [7:0]  HEX2,
    output wire [7:0]  HEX3,
    output wire [7:0]  HEX4,
    output wire [7:0]  HEX5
);

// DE10-Lite pushbuttons are active-LOW
wire rst  = ~KEY[0];
wire load = ~KEY[1];

// Design selector: SW[9:5] selects 00..26
wire [4:0] sel = SW[9:5];
wire [4:0] in_sw = SW[4:0];

// 1 Hz slow clock from 50 MHz onboard oscillator (toggle every 25,000,000 cycles)
reg [24:0] clk_div = 25'd0;
reg        slow_clk = 1'b0;

always @(posedge MAX10_CLK1_50) begin
    if (clk_div == 25'd24_999_999) begin
        clk_div  <= 25'd0;
        slow_clk <= ~slow_clk;
    end else begin
        clk_div <= clk_div + 25'd1;
    end
end

// --- Output wires for all 27 designs ---
wire       ha_sum, ha_cout;
wire       fa_sum, fa_cout;
wire       hs_diff, hs_bout;
wire       fs_diff, fs_bout;
wire [3:0] rca_sum;
wire       rca_cout;
wire [3:0] cla_sum;
wire       cla_cout;
wire [3:0] sa_sum;
wire       sa_cout;
wire       enc_y1, enc_y2;
wire       penc_y1, penc_y2, penc_valid;
wire       dec_y1, dec_y2, dec_y3, dec_y4;
wire       mux_y;
wire       cmp_g, cmp_e, cmp_l;
wire       sr_q, dff_q, tff_q, jk_q;
wire [3:0] buf_out;
wire       siso_out;
wire [3:0] sipo_out;
wire       piso_out;
wire [3:0] pipo_out;
wire [3:0] ring_out;
wire [3:0] john_out;
wire [3:0] bidir_circ_out;
wire [3:0] bidir_out;
wire [1:0] ud_count;
wire [3:0] mod12_count;

// --- 00..06: Adders & Subtractors ---
half_adder  u_half_adder (.a(in_sw[1]), .b(in_sw[0]), .cout(ha_cout), .sum(ha_sum));
full_adder  u_full_adder (.a(in_sw[2]), .b(in_sw[1]), .cin(in_sw[0]), .cout(fa_cout), .sum(fa_sum));
half_sub    u_half_sub   (.a(in_sw[1]), .b(in_sw[0]), .borrow(hs_bout), .count(hs_diff));
full_sub    u_full_sub   (.a(in_sw[2]), .b(in_sw[1]), .borrowin(in_sw[0]), .borrowout(fs_bout), .count(fs_diff));

ripple_4bit u_ripple_4bit (
    .a({2'b00, in_sw[4:3]}),
    .b({2'b00, in_sw[2:1]}),
    .cin(in_sw[0]),
    .cout(rca_cout),
    .sum(rca_sum)
);

look_ahead u_look_ahead (
    .a({2'b00, in_sw[4:3]}),
    .b({2'b00, in_sw[2:1]}),
    .cin(in_sw[0]),
    .sum(cla_sum),
    .cout(cla_cout)
);

sub_adder u_sub_adder (
    .a({2'b00, in_sw[4:3]}),
    .b({2'b00, in_sw[2:1]}),
    .cin(in_sw[0]),
    .sum(sa_sum),
    .cout(sa_cout),
    .mode(in_sw[0])
);

// --- 07..11: Combinational Circuits ---
encoder4x2          u_encoder4x2          (.d1(in_sw[0]), .d2(in_sw[1]), .d3(in_sw[2]), .d4(in_sw[3]), .y1(enc_y1), .y2(enc_y2));
priority_encoder4x2 u_priority_encoder4x2 (.d1(in_sw[0]), .d2(in_sw[1]), .d3(in_sw[2]), .d4(in_sw[3]), .y1(penc_y1), .y2(penc_y2), .valid(penc_valid));
decoder2x4          u_decoder2x4          (.d1(in_sw[0]), .d2(in_sw[1]), .y1(dec_y1), .y2(dec_y2), .y3(dec_y3), .y4(dec_y4));
mux2X1              u_mux2X1              (.d1(in_sw[0]), .d2(in_sw[1]), .s(in_sw[2]), .y(mux_y));
comparator          u_comparator          (.a(in_sw[1]), .b(in_sw[0]), .g(cmp_g), .e(cmp_e), .l(cmp_l));

// --- 12..15: Flip-Flops (1 Hz clock) ---
sr  u_sr  (.s(in_sw[1]), .r(in_sw[0]), .clk(slow_clk), .q(sr_q));
dff u_dff (.d(in_sw[0]), .clk(slow_clk), .q(dff_q));
tff u_tff (.t(in_sw[0]), .clk(slow_clk), .q(tff_q));
jk  u_jk  (.j(in_sw[1]), .k(in_sw[0]), .clk(slow_clk), .q(jk_q));

// --- 16..26: Registers & Counters (1 Hz clock, KEY[0] = active-LOW reset) ---
buffer_reg     u_buffer_reg     (.clk(slow_clk), .rst(rst), .data_in(in_sw[3:0]), .data_out(buf_out));
siso           u_siso           (.data_in(in_sw[0]), .clk(slow_clk), .rst(rst), .data_out(siso_out));
sipo           u_sipo           (.data_in(in_sw[0]), .data_out(sipo_out), .clk(slow_clk), .rst(rst));
piso           u_piso           (.clk(slow_clk), .rst(rst), .data_in(in_sw[3:0]), .load(in_sw[4]), .data_out(piso_out));
pipo           u_pipo           (.clk(slow_clk), .rst(rst), .data_in(in_sw[3:0]), .data_out(pipo_out));
ring           u_ring           (.rst(rst), .clk(slow_clk), .data_out(ring_out));
johnson        u_johnson        (.rst(rst), .clk(slow_clk), .data_out(john_out));
bidir_circular u_bidir_circular (.rst(rst), .clk(slow_clk), .mode(in_sw[0]), .data_in(in_sw[4:1]), .data_out(bidir_circ_out));
bidir          u_bidir          (.rst(rst), .clk(slow_clk), .mode(in_sw[4]), .load(load), .data_in(in_sw[3:0]), .data_out(bidir_out));
up_down        u_up_down        (.clk(slow_clk), .rst(rst), .count(ud_count), .mode(in_sw[0]));
mod12          u_mod12          (.clk(slow_clk), .rst(rst), .mode(in_sw[0]), .count(mod12_count));

// --- Output Multiplexer ---
reg [8:0] led_out;
reg [3:0] hex0_val;
reg [3:0] hex1_val;
reg       hex1_en;

always @(*) begin
    led_out  = 9'd0;
    hex0_val = 4'd0;
    hex1_val = 4'd0;
    hex1_en  = 1'b0;

    case (sel)
        5'd0:  begin led_out = {7'd0, ha_cout, ha_sum};                  hex0_val = {3'd0, ha_sum};       hex1_val = {3'd0, ha_cout};    hex1_en = 1'b1; end
        5'd1:  begin led_out = {7'd0, fa_cout, fa_sum};                  hex0_val = {3'd0, fa_sum};       hex1_val = {3'd0, fa_cout};    hex1_en = 1'b1; end
        5'd2:  begin led_out = {7'd0, hs_bout, hs_diff};                 hex0_val = {3'd0, hs_diff};      hex1_val = {3'd0, hs_bout};    hex1_en = 1'b1; end
        5'd3:  begin led_out = {7'd0, fs_bout, fs_diff};                 hex0_val = {3'd0, fs_diff};      hex1_val = {3'd0, fs_bout};    hex1_en = 1'b1; end
        5'd4:  begin led_out = {4'd0, rca_cout, rca_sum};                hex0_val = rca_sum;              hex1_val = {3'd0, rca_cout};   hex1_en = 1'b1; end
        5'd5:  begin led_out = {4'd0, cla_cout, cla_sum};                hex0_val = cla_sum;              hex1_val = {3'd0, cla_cout};   hex1_en = 1'b1; end
        5'd6:  begin led_out = {4'd0, sa_cout, sa_sum};                  hex0_val = sa_sum;               hex1_val = {3'd0, sa_cout};    hex1_en = 1'b1; end
        5'd7:  begin led_out = {7'd0, enc_y2, enc_y1};                   hex0_val = {2'd0, enc_y2, enc_y1}; end
        5'd8:  begin led_out = {6'd0, penc_valid, penc_y2, penc_y1};     hex0_val = {2'd0, penc_y2, penc_y1}; hex1_val = {3'd0, penc_valid}; hex1_en = 1'b1; end
        5'd9:  begin led_out = {5'd0, dec_y4, dec_y3, dec_y2, dec_y1};   hex0_val = {dec_y4, dec_y3, dec_y2, dec_y1}; end
        5'd10: begin led_out = {8'd0, mux_y};                            hex0_val = {3'd0, mux_y}; end
        5'd11: begin led_out = {6'd0, cmp_g, cmp_e, cmp_l};              hex0_val = {1'd0, cmp_g, cmp_e, cmp_l}; end
        5'd12: begin led_out = {8'd0, sr_q};                             hex0_val = {3'd0, sr_q}; end
        5'd13: begin led_out = {8'd0, dff_q};                            hex0_val = {3'd0, dff_q}; end
        5'd14: begin led_out = {8'd0, tff_q};                            hex0_val = {3'd0, tff_q}; end
        5'd15: begin led_out = {8'd0, jk_q};                             hex0_val = {3'd0, jk_q}; end
        5'd16: begin led_out = {5'd0, buf_out};                          hex0_val = buf_out; end
        5'd17: begin led_out = {8'd0, siso_out};                         hex0_val = {3'd0, siso_out}; end
        5'd18: begin led_out = {5'd0, sipo_out};                         hex0_val = sipo_out; end
        5'd19: begin led_out = {8'd0, piso_out};                         hex0_val = {3'd0, piso_out}; end
        5'd20: begin led_out = {5'd0, pipo_out};                         hex0_val = pipo_out; end
        5'd21: begin led_out = {5'd0, ring_out};                         hex0_val = ring_out; end
        5'd22: begin led_out = {5'd0, john_out};                         hex0_val = john_out; end
        5'd23: begin led_out = {5'd0, bidir_circ_out};                   hex0_val = bidir_circ_out; end
        5'd24: begin led_out = {5'd0, bidir_out};                        hex0_val = bidir_out; end
        5'd25: begin led_out = {7'd0, ud_count};                         hex0_val = {2'd0, ud_count}; end
        5'd26: begin led_out = {5'd0, mod12_count};                      hex0_val = mod12_count; end
        default: begin led_out = 9'd0; hex0_val = 4'd0; hex1_en = 1'b0; end
    endcase
end

// LEDR[9] = 1 Hz clock heartbeat so you can see the clock ticking on camera
assign LEDR = {slow_clk, led_out};

// Decimal digits for active design selector (00..31) on HEX5..HEX4
reg [3:0] sel_tens, sel_ones;
always @(*) begin
    if (sel < 5'd10) begin
        sel_tens = 4'd0;
        sel_ones = sel[3:0];
    end else if (sel < 5'd20) begin
        sel_tens = 4'd1;
        sel_ones = sel - 5'd10;
    end else if (sel < 5'd30) begin
        sel_tens = 4'd2;
        sel_ones = sel - 5'd20;
    end else begin
        sel_tens = 4'd3;
        sel_ones = sel - 5'd30;
    end
end

// Active-LOW 7-segment decoder (dp = 1 = OFF)
function [7:0] seg7;
    input [3:0] val;
    input       enable;
    begin
        if (!enable)
            seg7 = 8'b1111_1111;
        else
            case (val)
                4'h0: seg7 = 8'b1100_0000;
                4'h1: seg7 = 8'b1111_1001;
                4'h2: seg7 = 8'b1010_0100;
                4'h3: seg7 = 8'b1011_0000;
                4'h4: seg7 = 8'b1001_1001;
                4'h5: seg7 = 8'b1001_0010;
                4'h6: seg7 = 8'b1000_0010;
                4'h7: seg7 = 8'b1111_1000;
                4'h8: seg7 = 8'b1000_0000;
                4'h9: seg7 = 8'b1001_0000;
                4'hA: seg7 = 8'b1000_1000;
                4'hB: seg7 = 8'b1000_0011;
                4'hC: seg7 = 8'b1100_0110;
                4'hD: seg7 = 8'b1010_0001;
                4'hE: seg7 = 8'b1000_0110;
                4'hF: seg7 = 8'b1000_1110;
                default: seg7 = 8'b1111_1111;
            endcase
    end
endfunction

assign HEX5 = seg7(sel_tens, 1'b1);
assign HEX4 = seg7(sel_ones, 1'b1);
assign HEX3 = seg7({3'b000, in_sw[4]}, in_sw[4]);
assign HEX2 = seg7(in_sw[3:0], 1'b1);
assign HEX1 = seg7(hex1_val, hex1_en);
assign HEX0 = seg7(hex0_val, (sel <= 5'd26));

endmodule
