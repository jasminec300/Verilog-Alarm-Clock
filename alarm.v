module alarm(
input wire alarm1, alarm2, //slide switches
input wire min_up, hr_up, //push buttons
input wire mt, clk, rst,
output wire GLED1, GLED2, //green LEDs //indicate alarm is scheduled
output reg RLED, //red LED //flashing alarm
output reg [6:0] a1_seg_hr_msb, a1_seg_hr_lsb, a1_seg_min_msb, a1_seg_min_lsb,
output reg [6:0] a2_seg_hr_msb, a2_seg_hr_lsb, a2_seg_min_msb, a2_seg_min_lsb
);

reg [3:0] a1_hr_msb, a1_hr_lsb, a1_min_msb, a1_min_lsb;
reg [3:0] a2_hr_msb, a2_hr_lsb, a2_min_msb, a2_min_lsb;

wire [3:0] hr_msb, hr_lsb, min_msb, min_lsb;

reg [31:0] cnt;
reg en2Hz;

assign GLED1 = alarm1;
assign GLED2 = alarm2;

rtc clock(
.clk(clk), .mt(mt), .rst(rst),
.min_up(min_up), .hr_up(hr_up),
.hr_msb(hr_msb), .hr_lsb(hr_lsb), .min_msb(min_msb), .min_lsb(min_lsb)
);

always @(posedge clk or posedge rst) begin
if (rst) begin
	a1_hr_msb <= 4'b0111;
	a1_hr_lsb <= 4'b0000;
	a1_min_msb <= 4'b0000;
	a1_min_lsb <= 4'b0000;
	
	a2_hr_msb <= 4'b1000;
	a2_hr_lsb <= 4'b0000;
	a2_min_msb <= 4'b0000;
	a2_min_lsb <= 4'b0000;
end
else begin
	if (mt) begin
		//alarm 1 military time
		if (alarm1 && min_up) begin
			if (a1_min_lsb == 4'b1001) begin
				a1_min_lsb <= 4'b0000;
				if (a1_min_msb == 4'b0101) begin
					a1_min_msb <= 4'b0000;
				end
				else begin
					a1_min_msb <= a1_min_msb + 4'b0001;
				end
			end
			else begin
				a1_min_lsb <= a1_min_lsb + 4'b0001;
			end
		end
		else if (alarm1 && hr_up) begin
			if (a1_hr_lsb == 4'b1001) begin
				a1_hr_lsb <= 4'b0000;
				if (a1_hr_msb == 4'b0010) begin
					a1_hr_msb <= 4'b0000;
				end
				else begin
					a1_hr_msb <= a1_hr_msb + 4'b0001;
				end
			end
			else if (a1_hr_msb == 4'b0010 && a1_hr_lsb == 4'b0011) begin
				a1_hr_msb <= 4'b0000;
				a1_hr_lsb <= 4'b0000;
			end
			else begin
				a1_hr_lsb <= a1_hr_lsb + 4'b0001;
			end
		end
		//alarm 2 military time
		else if (alarm2 && min_up) begin
			if (a2_min_lsb == 4'b1001) begin
				a2_min_lsb <= 4'b0000;
				if (a2_min_msb == 4'b0101) begin
					a2_min_msb <= 4'b0000;
				end
				else begin
					a2_min_msb <= a2_min_msb + 4'b0001;
				end
			end
			else begin
				a2_min_lsb <= a2_min_lsb + 4'b0001;
			end
		end
		else if (alarm2 && hr_up) begin
			if (a2_hr_lsb == 4'b1001) begin
				a2_hr_lsb <= 4'b0000;
				if (a2_hr_msb == 4'b0010) begin
					a2_hr_msb <= 4'b0000;
				end
				else begin
					a2_hr_msb <= a2_hr_msb + 4'b0001;
				end
			end
			else if (a2_hr_msb == 4'b0010 && a2_hr_lsb == 4'b0011) begin
				a2_hr_msb <= 4'b0000;
				a2_hr_lsb <= 4'b0000;
			end
			else begin
				a2_hr_lsb <= a2_hr_lsb + 4'b0001;
			end
		end
	end
	else begin
	//alarm 1 ampm time
		if (alarm1 && min_up) begin
			if (a1_min_lsb == 4'b1001) begin
				a1_min_lsb <= 4'b0000;
				if (a1_min_msb == 4'b0101) begin
					a1_min_msb <= 4'b0000;
				end
				else begin
					a1_min_msb <= a1_min_msb + 4'b0001;
				end
			end
			else begin
				a1_min_lsb <= a1_min_lsb + 4'b0001;
			end
		end
		else if (alarm1 && hr_up) begin
			if (a1_hr_lsb == 4'b1001) begin
				a1_hr_lsb <= 4'b0000;
				if (a1_hr_msb == 4'b0001) begin
					a1_hr_msb <= 4'b0000;
				end
				else begin
					a1_hr_msb <= a1_hr_msb + 4'b0001;
				end
			end
			else if (a1_hr_msb == 4'b0001 && a1_hr_lsb == 4'b0010) begin
				a1_hr_msb <= 4'b0000;
				a1_hr_lsb <= 4'b0001;
			end
			else begin
				a1_hr_lsb <= a1_hr_lsb + 4'b0001;
			end
		end
		//alarm 2 ampm time
		else if (alarm2 && min_up) begin
			if (a2_min_lsb == 4'b1001) begin
				a2_min_lsb <= 4'b0000;
				if (a2_min_msb == 4'b0101) begin
					a2_min_msb <= 4'b0000;
				end
				else begin
					a2_min_msb <= a2_min_msb + 4'b0001;
				end
			end
			else begin
				a2_min_lsb <= a2_min_lsb + 4'b0001;
			end
		end
		else if (alarm2 && hr_up) begin
			if (a2_hr_lsb == 4'b1001) begin
				a2_hr_lsb <= 4'b0000;
				if (a2_hr_msb == 4'b0001) begin
					a2_hr_msb <= 4'b0000;
				end
				else begin
					a2_hr_msb <= a2_hr_msb + 4'b0001;
				end
			end
			else if (a2_hr_msb == 4'b0001 && a2_hr_lsb == 4'b0010) begin
				a2_hr_msb <= 4'b0000;
				a2_hr_lsb <= 4'b0001;
			end
			else begin
				a2_hr_lsb <= a2_hr_lsb + 4'b0001;
			end
		end
	end
end
end

function [6:0] seg7;
input [3:0] d;
case (d)
4'b0000: seg7 = 7'b1000000; // 0
4'b0001: seg7 = 7'b1111001; // 1
4'b0010: seg7 = 7'b0100100; // 2
4'b0011: seg7 = 7'b0110000; // 3
4'b0100: seg7 = 7'b0011001; // 4
4'b0101: seg7 = 7'b0010010; // 5
4'b0110: seg7 = 7'b0000010; // 6
4'b0111: seg7 = 7'b1111000; // 7
4'b1000: seg7 = 7'b0000000; // 8
4'b1001: seg7 = 7'b0010000; // 9
default: seg7 = 7'b1111111; // blank
endcase
endfunction

always @(*) begin
a1_seg_hr_msb = seg7(a1_hr_msb);
a1_seg_hr_lsb = seg7(a1_hr_lsb);
a1_seg_min_msb = seg7(a1_min_msb);
a1_seg_min_lsb = seg7(a1_min_lsb);

a2_seg_hr_msb = seg7(a2_hr_msb);
a2_seg_hr_lsb = seg7(a2_hr_lsb);
a2_seg_min_msb = seg7(a2_min_msb);
a2_seg_min_lsb = seg7(a2_min_lsb);
end

always @(posedge clk or posedge rst) begin
if (rst) begin
	cnt <= 32'b0;
	en2Hz <= 1'b0;
end
else if (cnt == 13999999) begin
	cnt <= 32'b0;
	en2Hz <= 1'b1;
end
else begin
	cnt <= cnt + 1;
	en2Hz <= 1'b0;
end
end

wire a1, a2, alarm;

assign a1 = alarm1 && ({a1_hr_msb, a1_hr_lsb, a1_min_msb, a1_min_lsb} == {hr_msb, hr_lsb, min_msb, min_lsb});
assign a2 = alarm2 && ({a2_hr_msb, a2_hr_lsb, a2_min_msb, a2_min_lsb} == {hr_msb, hr_lsb, min_msb, min_lsb});
assign alarm = a1 || a2;

always @(posedge clk) begin
if (alarm) begin
	RLED <= 1;
end
else begin
	RLED <= 0;
end
end

endmodule