module crypto_tracer#(
	parameter string LOG_FILE = "../build/rtl_trace.log"
)(
	input 		clk,
	input 		rst,
	input [31:0] 	fetch_pc,
	input [31:0]    inst,
	input 		rd_wen,
	input [4:0] 	rd_waddr,
	input [31:0] 	rd_wdata

);


reg [31:0] pc_s1, pc_s2, pc_s3, pc_s4; // using 4 stage shift register to capture PC (since 4 stage pipeline design)
reg [31:0] inst_s1, inst_s2, inst_wb; 

always @(posedge clk or posedge rst) begin
    if (rst) begin
        inst_s1 <= 32'd0;
        inst_s2 <= 32'd0;
        inst_wb <= 32'd0;
    end else begin
        inst_s1 <= inst; 
        inst_s2 <= inst_s1;
        inst_wb <= inst_s2;
    end
end




always@(posedge clk or posedge rst) begin
	if(rst)	begin
		pc_s1 <= 0;
		pc_s2 <= 0;
		pc_s3 <= 0;
		pc_s4 <= 0;
	end else begin
		pc_s1 <= fetch_pc;
		pc_s2 <= pc_s1;
		pc_s3 <= pc_s2;
 		pc_s4 <= pc_s3;
	end
end

integer fd;

initial begin				
	fd = $fopen(LOG_FILE,"w");
end


always@(posedge clk) begin
	if(!rst && rd_wen && (rd_waddr != 0)) begin
		$fdisplay(fd, "0x%08h (0x%08h) x%0d 0x%08h", pc_s4, inst_wb, rd_waddr, rd_wdata);
		$fflush(fd);
	end
end


endmodule
