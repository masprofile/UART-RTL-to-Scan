`timescale 1ns/1ps

module tb_uart_rx;
    parameter integer BAUD = 115_200;
    localparam integer CLK_HZ = 50_000_000;
    localparam integer CLK_NS = 20;
    localparam integer CLKS_PER_BIT = (CLK_HZ + BAUD / 2) / BAUD;
    localparam integer BIT_NS = CLK_NS * CLKS_PER_BIT;

    reg clk = 0;
    always #(CLK_NS / 2) clk = ~clk;
    reg rst = 1;
    reg rx_serial = 1;
    wire [7:0] rx_data;
    wire rx_valid, framing_error, overrun;
    reg rx_ready = 1;

    uart_rx #(.CLK_HZ(CLK_HZ), .BAUD(BAUD)) dut (.*);

    reg [7:0] expected [0:299];
    reg [7:0] held_data;
    reg was_stalled = 0;
    integer expected_count = 0;
    integer received = 0;
    integer framing_count = 0;
    integer overrun_count = 0;

    always @(posedge clk) begin
        if (!rst) begin
            if (was_stalled && (rx_valid !== 1'b1 || rx_data !== held_data))
                $fatal(1, "RX changed the pending byte during backpressure");
            held_data = rx_data;
            was_stalled = rx_valid && !rx_ready;
            if (rx_valid && rx_ready) begin
                if (received >= expected_count || rx_data !== expected[received])
                    $fatal(1, "RX byte %0d: got %02x, expected %02x",
                           received, rx_data, expected[received]);
                received = received + 1;
            end
            if (framing_error) framing_count = framing_count + 1;
            if (overrun) overrun_count = overrun_count + 1;
        end else begin
            was_stalled = 0;
        end
    end

    task automatic send(input reg [7:0] value, input integer bit_ns, input reg stop_bit);
        integer bit_number;
        begin
            rx_serial = 0;
            #(bit_ns);
            for (bit_number = 0; bit_number < 8; bit_number = bit_number + 1) begin
                rx_serial = value[bit_number];
                #(bit_ns);
            end
            rx_serial = stop_bit;
            #(bit_ns);
        end
    endtask

    task automatic send_good(input reg [7:0] value, input integer bit_ns);
        begin
            expected[expected_count] = value;
            expected_count = expected_count + 1;
            send(value, bit_ns, 1'b1);
        end
    endtask

    task automatic check_counts(input integer framing_expected, input integer overrun_expected);
        begin
            repeat (4) @(negedge clk);
            #3;
            if (received != expected_count || framing_count != framing_expected ||
                overrun_count != overrun_expected)
                $fatal(1, "RX totals got %0d bytes, %0d framing, %0d overrun. Expected %0d, %0d, %0d",
                       received, framing_count, overrun_count,
                       expected_count, framing_expected, overrun_expected);
        end
    endtask

    integer value;
    initial if ($test$plusargs("vcd")) begin
        $dumpfile("uart_rx.vcd");
        $dumpvars(1,tb_uart_rx);
    end
    initial begin
        repeat (3) @(negedge clk);
        rst = 0;
        #3;  // Serial transitions are independent of the FPGA clock.

        rx_serial = 0;
        #(2 * CLK_NS);
        rx_serial = 1;
        #(2 * BIT_NS);
        check_counts(0, 0);

        if (CLKS_PER_BIT <= 13) begin
            for (value = 0; value < 256; value = value + 1)
                send_good(value[7:0], BIT_NS);
        end else begin
            send_good(8'h00, BIT_NS);
            send_good(8'hff, BIT_NS);
            send_good(8'h96, BIT_NS);
            send_good(8'h80, BIT_NS);
        end
        send_good(8'hd3, BIT_NS * 98 / 100);
        send_good(8'ha6, BIT_NS * 102 / 100);
        check_counts(0, 0);

        // Hold one byte pending, then send another to exercise the overrun path.
        rx_ready = 0;
        send_good(8'h31, BIT_NS);
        send(8'h32, BIT_NS, 1'b1);
        if (rx_valid !== 1'b1 || rx_data !== 8'h31 || overrun_count != 1)
            $fatal(1, "RX did not retain the first byte on overrun");
        rx_ready = 1;
        check_counts(0, 1);

        // A bad stop bit and an extended low line generate one framing error.
        send(8'h77, BIT_NS, 1'b0);
        #(20 * BIT_NS);
        rx_serial = 1;
        #(2 * BIT_NS);
        check_counts(1, 1);
        send_good(8'h7e, BIT_NS);
        check_counts(1, 1);

        // Reset flushes a pending byte before the next frame.
        rx_ready = 0;
        send(8'hcc, BIT_NS, 1'b1);
        if (rx_valid !== 1'b1 || rx_data !== 8'hcc) $fatal(1, "RX reset setup failed");
        @(negedge clk);
        rst = 1;
        @(negedge clk);
        if (rx_valid !== 1'b0) $fatal(1, "Reset did not clear RX valid");
        rst = 0;
        rx_ready = 1;
        #3;
        send_good(8'h69, BIT_NS);
        check_counts(1, 1);

        $display("PASS RX: %0d received bytes, false start, clock mismatch, overrun, framing and recovery (%0d clocks/bit)",
                 received, CLKS_PER_BIT);
        $finish;
    end

    initial begin
        #(BIT_NS * 4000);
        $fatal(1, "RX test timed out");
    end
endmodule
