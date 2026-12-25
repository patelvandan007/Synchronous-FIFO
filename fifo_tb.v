`timescale 1ns/1ps

module fifo_tb;

    reg clk, rst, wr_enb, rd_enb;
    reg [7:0] data_in;

    wire full, empty;
    wire [7:0] data_out;

    integer i;

    fifo dut (
        .clk(clk),
        .rst(rst),
        .wr_enb(wr_enb),
        .data_in(data_in),
        .rd_enb(rd_enb),
        .full(full),
        .empty(empty),
        .data_out(data_out)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        wr_enb = 0;
        rd_enb = 0;
        data_in = 0;

        #12;
        rst = 0;

        #8;
        wr_enb = 1;

        for (i = 0; i < 7; i = i + 1) begin
            data_in = i + 1;
            #10;
        end

        wr_enb = 0;
        rd_enb = 1;

        #70;

        rd_enb = 0;

        #10;
        $finish;

    end

endmodule
