module UART_TX_core(input CLK, RST, PAR_TYP, PAR_EN, input [7:0] P_DATA,
               input DATA_VALID, output reg TX_OUT, Busy);
    reg [9:0] shift;
    reg [3:0] left;
    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            TX_OUT <= 1'b1;
            Busy <= 1'b0;
            shift <= 0;
            left <= 0;
        end else if (!Busy) begin
            if (DATA_VALID) begin
                TX_OUT <= 1'b0;
                Busy <= 1'b1;
                shift <= {1'b1, PAR_EN ? ((^P_DATA) ^ PAR_TYP) : 1'b1, P_DATA};
                left <= PAR_EN ? 4'd10 : 4'd9;
            end
        end else if (left != 0) begin
            TX_OUT <= shift[0];
            shift <= {1'b1, shift[9:1]};
            left <= left - 1'b1;
        end else begin
            Busy <= 1'b0;
        end
    end
endmodule
