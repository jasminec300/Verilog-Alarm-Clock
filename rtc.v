module rtc(
input wire clk, rst,
input wire mt, //military time //12/24 slide switch
input wire set_time, //slide switch
input wire min_up, hr_up, //increment time //push buttons
output reg [3:0] hr_msb, hr_lsb, min_msb, min_lsb,
output reg [6:0] seg_hr_msb, seg_hr_lsb, seg_min_msb, seg_min_lsb
);

reg [31:0] cnt;
reg en17mHz;

always @(posedge clk or posedge rst) begin
if (rst) begin
	cnt <= 32'b0;
	en17mHz <= 1'b0;
end
else if (cnt == 1676646706) begin
	cnt <= 32'b0;
	en17mHz <= 1'b1;
end
else begin
	cnt <= cnt + 1;
	en17mHz <= 1'b0;
end
end

always @(posedge clk or posedge rst) begin
if(rst) begin
	if(mt) begin
		hr_msb <= 4'b0000;
		hr_lsb <= 4'b0000;
		min_msb <= 4'b0000;
		min_lsb <= 4'b0000;
	end
	else begin
		hr_msb <= 4'b0001;
		hr_lsb <= 4'b0010;
		min_msb <= 4'b0000;
		min_lsb <= 4'b0000;
	end
end
else if (set_time) begin
	if (min_up) begin
		if (min_lsb == 4'b1001) begin
			min_lsb <= 4'b0000;
			if (min_msb == 4'b0101) begin
				min_msb <= 4'b0000;
			end
			else begin
				min_msb <= min_msb + 4'b0001;
			end
		end
		else begin
			min_lsb <= min_lsb + 4'b0001;
		end
	end
	else if (hr_up) begin
		if (mt) begin
			if (hr_lsb == 4'b1001) begin
				hr_lsb <= 4'b0000;
				if (hr_msb == 4'b0010) begin
					hr_msb <= 4'b0000;
				end
				else begin
					hr_msb <= hr_msb + 4'b0001;
				end
			end
			else if (hr_msb == 4'b0010 && hr_lsb == 4'b0011) begin
				hr_msb <= 4'b0000;
				hr_lsb <= 4'b0000;
			end
			else begin
				hr_lsb <= hr_lsb + 4'b0001;
			end
		end
		else begin
			if (hr_lsb == 4'b1001) begin
				hr_lsb <= 4'b0000;
				if (hr_msb == 4'b0001) begin
					hr_msb <= 4'b0000;
				end
				else begin
					hr_msb <= hr_msb + 4'b0001;
				end
			end
			else if (hr_msb == 4'b0001 && hr_lsb == 4'b0010) begin
				hr_msb <= 4'b0000;
				hr_lsb <= 4'b0001;
			end
			else begin
				hr_lsb <= hr_lsb + 4'b0001;
			end
		end
	end
end	
else if (en17mHz) begin
	if (mt) begin
		if (min_lsb == 4'b1001) begin
			min_lsb <= 4'b0000;
			if (min_msb == 4'b0101) begin
				min_msb <= 4'b0000;
				if (hr_lsb == 4'b1001) begin
					hr_lsb <= 4'b0000;
					if (hr_msb == 4'b0010) begin
						hr_msb <= 4'b0000;
					end
					else begin
						hr_msb <= hr_msb + 4'b0001;
					end
				end
				else if (hr_msb == 4'b0010 && hr_lsb == 4'b0011) begin
					hr_msb <= 4'b0000;
					hr_lsb <= 4'b0000;
				end
				else begin
					hr_lsb <= hr_lsb + 4'b0001;
				end
			end
			else begin
				min_msb <= min_msb + 4'b0001;
			end
		end
		else begin
			min_lsb <= min_lsb + 4'b0001;
		end
	end
	else begin
		if (min_lsb == 4'b1001) begin
			min_lsb <= 4'b0000;
			if (min_msb == 4'b0101) begin
				min_msb <= 4'b0000;
				if (hr_lsb == 4'b1001) begin
					hr_lsb <= 4'b0000;
					if (hr_msb == 4'b0001) begin
						hr_msb <= 4'b0000;
					end
					else begin
						hr_msb <= hr_msb + 4'b0001;
					end
				end
				else if (hr_msb == 4'b0001 && hr_lsb == 4'b0010) begin
					hr_msb <= 4'b0000;
					hr_lsb <= 4'b0001;
				end
				else begin
					hr_lsb <= hr_lsb + 4'b0001;
				end
			end
			else begin
				min_msb <= min_msb + 4'b0001;
			end
		end
		else begin
			min_lsb <= min_lsb + 4'b0001;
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
seg_hr_msb = seg7(hr_msb);
seg_hr_lsb = seg7(hr_lsb);
seg_min_msb = seg7(min_msb);
seg_min_lsb = seg7(min_lsb);
end

endmodule