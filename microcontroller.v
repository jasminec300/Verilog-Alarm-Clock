//Jasmine, Sophia, and Leahni Alarm Clock Radio code
module microcontroller(
input wire clk,
input wire PB1, //rst //push button
input wire PB2, //min_up push button
input wire PB3, //hr_up push button
input wire SW1, //mt //military time //12/24 slide switch
input wire SW2, //set_time slide switch

output wire [3:0] hr_msb, hr_lsb, min_msb, min_lsb, //rtc
output wire [6:0] seg_hr_msb, //seven-segment 1
output wire [6:0] seg_hr_lsb, //seven-segment 2
output wire [6:0] seg_min_msb, //seven-segment 3
output wire [6:0] seg_min_lsb, // seven-segment 4


input wire SW3, //alarm1
input wire SW4, //alarm2

output wire GLED1, GLED2, //green LEDs //indicate alarm is scheduled
output wire RLED, //reg LED //flashing alarm
output wire [6:0] a1_seg_hr_msb, //seven-segment 5
output wire [6:0] a1_seg_hr_lsb, //seven-segment 6
output wire [6:0] a1_seg_min_msb, //seven-segment 7
output wire [6:0] a1_seg_min_lsb, //seven-segment 8
output wire [6:0] a2_seg_hr_msb, //seven-segment 5
output wire [6:0] a2_seg_hr_lsb, //seven-segment 6
output wire [6:0] a2_seg_min_msb, //seven-segment 7
output wire [6:0] a2_seg_min_lsb, //seven-segment 8

output wire btntick2, btntick3
);

rtc seven_segment_display(
.clk(clk), .rst(PB1), .mt(SW1),
.set_time(SW2), .min_up(btn_tick2), .hr_up(btn_tick3),
.hr_msb(hr_msb), .hr_lsb(hr_lsb), .min_msb(min_msb), .min_lsb(min_lsb),
.seg_hr_msb(seg_hr_msb), .seg_hr_lsb(seg_hr_lsb), .seg_min_msb(seg_min_msb), .seg_min_lsb(seg_min_lsb)
);

alarm buzzer(
.alarm1(SW3), .alarm2(SW4),
.min_up(btn_tick2), .hr_up(btn_tick3),
.mt(SW1), .clk(clk), .rst(PB1),
.GLED1(GLED1), .GLED2(GLED2), .RLED(RLED),
.a1_seg_hr_msb(a1_seg_hr_msb), .a1_seg_hr_lsb(a1_seg_hr_lsb), .a1_seg_min_msb(a1_seg_min_msb), .a1_seg_min_lsb(a1_seg_min_lsb),
.a2_seg_hr_msb(a2_seg_hr_msb), .a2_seg_hr_lsb(a2_seg_hr_lsb), .a2_seg_min_msb(a2_seg_min_msb), .a2_seg_min_lsb(a2_seg_min_lsb)
);

button_debounce push_button2(
.clk(clk), .rst(PB1), .btn_in(PB2), .btn_tick(btn_tick2)
);

button_debounce push_button3(
.clk(clk), .rst(PB1), .btn_in(PB3), .btn_tick(btn_tick3)
);
endmodule