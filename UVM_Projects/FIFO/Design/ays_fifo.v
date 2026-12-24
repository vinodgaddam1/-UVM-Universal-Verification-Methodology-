/*
    Asynchronous FIFO

    Features:
    1. Separate write and read clocks
    2. Binary read and write pointers
    3. Gray code conversion
    4. Two-flop synchronizers
    5. Full and empty detection
    6. Overflow and underflow flags
    7. Active-low asynchronous reset
*/

`define DEPTH      16
`define WIDTH      8
`define ADDR_WIDTH $clog2(`DEPTH)

module asy_fifo (
    input wr_clk,
    input rd_clk,
    input rst,

    input [`WIDTH-1:0] wdata,
    input wr_en,
    output full,
    output overflow,

    output reg [`WIDTH-1:0] rdata,
    input rd_en,
    output empty,
    output underflow
);

    // ------------------------------------------------
    // Pointer declarations
    // ------------------------------------------------

    reg [`ADDR_WIDTH:0] wr_pointer;
    reg [`ADDR_WIDTH:0] rd_pointer;

    reg [`ADDR_WIDTH:0] wr_pointer_gray;
    reg [`ADDR_WIDTH:0] rd_pointer_gray;

    // FIFO memory
    reg [`WIDTH-1:0] mem [0:`DEPTH-1];

    // ------------------------------------------------
    // Synchronizer registers
    // ------------------------------------------------

    reg [`ADDR_WIDTH:0] rd_ptr_gray_sync1;
    reg [`ADDR_WIDTH:0] rd_ptr_gray_sync2;

    reg [`ADDR_WIDTH:0] wr_ptr_gray_sync1;
    reg [`ADDR_WIDTH:0] wr_ptr_gray_sync2;

    // ------------------------------------------------
    // Next pointer declarations
    // ------------------------------------------------

    wire [`ADDR_WIDTH:0] wr_pointer_next;
    wire [`ADDR_WIDTH:0] rd_pointer_next;

    wire [`ADDR_WIDTH:0] wr_pointer_gray_next;
    wire [`ADDR_WIDTH:0] rd_pointer_gray_next;

    // ------------------------------------------------
    // FIFO status flags
    // ------------------------------------------------

    reg full_reg;
    reg empty_reg;

    wire full_next;
    wire empty_next;

    assign full  = full_reg;
    assign empty = empty_reg;

    // ------------------------------------------------
    // Valid write and read enables
    // ------------------------------------------------

    wire wr_en_valid;
    wire rd_en_valid;

    assign wr_en_valid = wr_en && !full;
    assign rd_en_valid = rd_en && !empty;

    // ------------------------------------------------
    // Next binary pointer calculation
    // ------------------------------------------------

    assign wr_pointer_next = wr_pointer + wr_en_valid;

    assign rd_pointer_next = rd_pointer + rd_en_valid;

    // ------------------------------------------------
    // Binary to Gray conversion
    // ------------------------------------------------

    assign wr_pointer_gray_next =
        (wr_pointer_next >> 1) ^ wr_pointer_next;

    assign rd_pointer_gray_next =
        (rd_pointer_next >> 1) ^ rd_pointer_next;

    // ------------------------------------------------
    // FULL detection
    // ------------------------------------------------

    assign full_next =
        (wr_pointer_gray_next ==
        {
            ~rd_ptr_gray_sync2[`ADDR_WIDTH:`ADDR_WIDTH-1],
             rd_ptr_gray_sync2[`ADDR_WIDTH-2:0]
        });

    // ------------------------------------------------
    // EMPTY detection
    // ------------------------------------------------

    assign empty_next =
        (rd_pointer_gray_next == wr_ptr_gray_sync2);

    // ------------------------------------------------
    // Overflow and underflow
    // ------------------------------------------------

    assign overflow  = wr_en && full;

    assign underflow = rd_en && empty;

    // ------------------------------------------------
    // WRITE CLOCK DOMAIN
    // ------------------------------------------------

    always @(posedge wr_clk or negedge rst) begin

        if (!rst) begin

            wr_pointer      <= 0;
            wr_pointer_gray <= 0;
            full_reg        <= 0;

        end

        else begin

            if (wr_en_valid) begin

                mem[wr_pointer[`ADDR_WIDTH-1:0]] <= wdata;

            end

            wr_pointer      <= wr_pointer_next;
            wr_pointer_gray <= wr_pointer_gray_next;

            full_reg <= full_next;

        end

    end

    // ------------------------------------------------
    // READ CLOCK DOMAIN
    // ------------------------------------------------

    always @(posedge rd_clk or negedge rst) begin

        if (!rst) begin

            rd_pointer      <= 0;
            rd_pointer_gray <= 0;
            rdata           <= 0;
            empty_reg       <= 1;

        end

        else begin

            if (rd_en_valid) begin

                rdata <= mem[rd_pointer[`ADDR_WIDTH-1:0]];

            end

            rd_pointer      <= rd_pointer_next;
            rd_pointer_gray <= rd_pointer_gray_next;

            empty_reg <= empty_next;

        end

    end

    // ------------------------------------------------
    // READ POINTER SYNCHRONIZATION
    // Read pointer crosses into write clock domain
    // ------------------------------------------------

    always @(posedge wr_clk or negedge rst) begin

        if (!rst) begin

            rd_ptr_gray_sync1 <= 0;
            rd_ptr_gray_sync2 <= 0;

        end

        else begin

            rd_ptr_gray_sync1 <= rd_pointer_gray;
            rd_ptr_gray_sync2 <= rd_ptr_gray_sync1;

        end

    end

    // ------------------------------------------------
    // WRITE POINTER SYNCHRONIZATION
    // Write pointer crosses into read clock domain
    // ------------------------------------------------

    always @(posedge rd_clk or negedge rst) begin

        if (!rst) begin

            wr_ptr_gray_sync1 <= 0;
            wr_ptr_gray_sync2 <= 0;

        end

        else begin

            wr_ptr_gray_sync1 <= wr_pointer_gray;
            wr_ptr_gray_sync2 <= wr_ptr_gray_sync1;

        end

    end

endmodule
