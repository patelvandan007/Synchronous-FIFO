module fifo (
    input clk,
    input rst,
    input wr_enb,
    input [7:0] data_in,
    input rd_enb,
    output full,
    output empty,
    output reg [7:0] data_out
);

    reg [2:0] wr_ptr = 0, rd_ptr = 0;

    reg [7:0] mem [0:7];

    integer i;

    always @(posedge clk) begin

        if (rst) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            data_out <= 0;

            for (i = 0; i < 8; i = i + 1) begin
                mem[i] <= 0;
            end
        end

        else begin

            if (wr_enb && full == 0) begin
                mem[wr_ptr] <= data_in;
                wr_ptr <= wr_ptr + 1'b1;
            end

            if (rd_enb && empty == 0) begin
                data_out <= mem[rd_ptr];
                rd_ptr <= rd_ptr + 1'b1;
            end

        end
    end

    assign full = ((wr_ptr + 1'b1) == rd_ptr);
    assign empty = (wr_ptr == rd_ptr);

endmodule
