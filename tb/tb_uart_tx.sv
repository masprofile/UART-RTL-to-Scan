`timescale 1ns/1ps
module tb_uart_tx;
reg CLK=0, RST=1, PAR_TYP=0, PAR_EN=0, DATA_VALID=0;
reg [7:0] P_DATA=0;
wire TX_OUT, Busy;
UART_TX dut(.*);
always #2.5 CLK=~CLK;
task automatic frame(input [7:0] data, input en, odd);
reg [10:0] expected;
integer bits,i;
begin
    @(negedge CLK);
    P_DATA=data; PAR_EN=en; PAR_TYP=odd; DATA_VALID=1;
    expected={1'b1,en ? (^data)^odd : 1'b1,data,1'b0};
    bits=en ? 11 : 10;
    for(i=0;i<bits;i=i+1) begin
        @(posedge CLK); #0.1;
        if(Busy!==1'b1 || TX_OUT!==expected[i])
            $fatal(1,"Frame mismatch byte %h bit %d",data,i);
        @(negedge CLK);
        DATA_VALID=(i==1);
        P_DATA=~data; PAR_EN=~en; PAR_TYP=~odd;
    end
    @(posedge CLK); #0.1;
    if(Busy!==0 || TX_OUT!==1) $fatal(1,"Idle mismatch");
end
endtask
integer i;
initial begin
    #1 RST=0; #1;
    if(TX_OUT!==1 || Busy!==0) $fatal(1,"Async reset mismatch");
    @(negedge CLK); RST=1;
    for(i=0;i<256;i=i+1) begin
        frame(i[7:0],0,0); frame(i[7:0],1,0); frame(i[7:0],1,1);
    end
    $display("PASS TX: 768 frames at 200 MHz, all byte values and parity modes");
    $finish;
end
endmodule
