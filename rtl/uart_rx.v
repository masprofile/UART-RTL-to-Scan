`timescale 1ns/1ps

module uart_rx #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer BAUD   = 115_200
) (
    input  wire       clk,
    input  wire       rst,
    input  wire       rx_serial,
    output reg  [7:0] rx_data,
    output reg        rx_valid,
    input  wire       rx_ready,
    output reg        framing_error,
    output reg        overrun
);
    localparam integer CLKS_PER_BIT = (CLK_HZ + BAUD / 2) / BAUD;
    localparam integer COUNT_BITS = $clog2(CLKS_PER_BIT);
    localparam integer BIT_RELOAD = CLKS_PER_BIT - 1;
    localparam integer HALF_RELOAD = CLKS_PER_BIT / 2 - 1;
    localparam [2:0] IDLE = 0, START = 1, DATA = 2, STOP = 3, WAIT_HIGH = 4;

    (* ASYNC_REG = "TRUE" *) reg rx_meta;
    (* ASYNC_REG = "TRUE" *) reg rx_sync;
    reg [2:0] state, bit_index;
    reg [7:0] shift_data;
    reg [COUNT_BITS-1:0] ticks;

    always @(posedge clk) begin
        if (rst) begin
            rx_meta <= 1'b1;
            rx_sync <= 1'b1;
        end else begin
            rx_meta <= rx_serial;
            rx_sync <= rx_meta;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            state         <= IDLE;
            bit_index     <= 0;
            shift_data    <= 0;
            ticks         <= 0;
            rx_data       <= 0;
            rx_valid      <= 1'b0;
            framing_error <= 1'b0;
            overrun       <= 1'b0;
        end else begin
            framing_error <= 1'b0;
            overrun       <= 1'b0;
            if (rx_valid && rx_ready)
                rx_valid <= 1'b0;

            case (state)
                IDLE: if (!rx_sync) begin
                    ticks <= HALF_RELOAD[COUNT_BITS-1:0];
                    state <= START;
                end

                START: begin
                    if (ticks != 0) begin
                        ticks <= ticks - 1'b1;
                    end else if (rx_sync) begin
                        state <= IDLE;
                    end else begin
                        ticks     <= BIT_RELOAD[COUNT_BITS-1:0];
                        bit_index <= 0;
                        state     <= DATA;
                    end
                end

                DATA: begin
                    if (ticks != 0) begin
                        ticks <= ticks - 1'b1;
                    end else begin
                        shift_data[bit_index] <= rx_sync;
                        ticks <= BIT_RELOAD[COUNT_BITS-1:0];
                        if (bit_index == 3'd7)
                            state <= STOP;
                        else
                            bit_index <= bit_index + 1'b1;
                    end
                end

                STOP: begin
                    if (ticks != 0) begin
                        ticks <= ticks - 1'b1;
                    end else if (!rx_sync) begin
                        framing_error <= 1'b1;
                        state <= WAIT_HIGH;
                    end else begin
                        state <= IDLE;
                        if (!rx_valid || rx_ready) begin
                            rx_data  <= shift_data;
                            rx_valid <= 1'b1;
                        end else begin
                            overrun <= 1'b1;
                        end
                    end
                end

                WAIT_HIGH: if (rx_sync) state <= IDLE;
                default: state <= IDLE;
            endcase
        end
    end
endmodule
