module button_debounce(
input wire clk, rst, btn_in,
output reg btn_tick
);

reg [19:0] cnt;
reg btn_sync_0, btn_sync_1;
reg btn_stable;

always @(posedge clk or posedge rst) begin
if (rst) begin
	btn_sync_0 <= 1'b0;
	btn_sync_1 <= 1'b0;
end
else begin
	btn_sync_0 <= btn_in;
	btn_sync_1 <= btn_sync_0;
end
end

always @(posedge clk or posedge rst) begin
if (rst) begin
	cnt <= 20'd0;
	btn_stable <= 1'b0;
	btn_tick <= 1'b0;
end
else begin
	btn_tick <= 1'b0;
	if (btn_sync_1 != btn_stable) begin
		if (cnt == 20'd559999) begin
			btn_stable <= btn_sync_1;
			cnt <= 20'd0;
			if (btn_sync_1 == 1'b1) begin
				btn_tick <= 1'b1;
			end
		end
		else begin
			cnt <= cnt + 1'b1;
		end
	end
	else begin
		cnt <= 20'd0;
	end
end
end
endmodule
