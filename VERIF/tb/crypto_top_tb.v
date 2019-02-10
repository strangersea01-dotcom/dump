`timescale 1ns/1ps

module tb_top;

    reg         clk;
    reg         rst;
    reg  [31:0] inst_write_en;
    wire [31:0] write_out;


riscv_scalar_cryptography_proscessor dut (
        .clk           (clk),
        .rst           (rst),
        .inst_write_en (inst_write_en),
        .write_out     (write_out)
    );


initial begin
	clk = 0;
	rst = 0;
end

always #10 clk = ~clk;



initial begin
	inst_write_en = 32'd0;
        rst           = 1'b1;

        // Hold reset and release after 2 clk cycle
        #20;
        rst = 1'b0;

        #2000;

        $display("[TB] RTL Simulation Completed. Trace saved to VERIF/build/rtl_trace.log");
        $finish;

end


initial begin
    $shm_open("wave.shm");
    $shm_probe("ACTMF");
end


bind riscv_scalar_cryptography_proscessor crypto_tracer #(
        .LOG_FILE("../../VERIF/build/rtl_trace.log")
    ) u_tracer (
        .clk      (clk),
        .rst      (rst),
        .fetch_pc (pc_inst_wire),
	.inst(fetch_inst_out_w),
        .rd_wen   (reg_enable_wb),
        .rd_waddr (rd_addr_w_wb),
        .rd_wdata (data_to_reg_w)
    );

endmodule
