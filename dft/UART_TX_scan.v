module UART_TX(input CLK, RST, PAR_TYP, PAR_EN, input [7:0] P_DATA,
               input DATA_VALID, output TX_OUT, Busy,
               input SI, SE, test_mode, scan_clk, scan_rst, output SO);
    wire core_clk = test_mode ? scan_clk : CLK;
    wire core_rst = test_mode ? scan_rst : RST;
    UART_TX_core core(core_clk, core_rst, PAR_TYP, PAR_EN, P_DATA, DATA_VALID, TX_OUT, Busy);
endmodule
