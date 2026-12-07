

//Module for shifting values of R to A1W12

module shiftR(mul_a1_w12,clk,j,Bus_W12,Bus_A1W12,PW12,R,fpga_reset,initialA1W12,msr1);
    input mul_a1_w12, fpga_reset,msr1;
    input clk;
    input  [15:0] j;
    input [7:0] PW12;
    input [16:0] R;
    input [16:0] initialA1W12;
    output reg [7:0] Bus_W12;
    output reg [16:0] Bus_A1W12;
    reg temp1;
    always@ (posedge clk)
    begin
         if(fpga_reset) begin
               temp1<=0;
	        Bus_W12 <= 0; Bus_A1W12 <=16'd0; end
         else if (mul_a1_w12 && msr1 && temp1==1'd0) begin
                Bus_W12 <= PW12; Bus_A1W12 <= initialA1W12; temp1<=temp1+1'd1;
                          end
       else if (mul_a1_w12 && temp1) begin
               Bus_W12 <= PW12; Bus_A1W12 <= R;
                          end                   
    end
endmodule