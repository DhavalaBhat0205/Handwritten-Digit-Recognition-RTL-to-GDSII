

//Module for shifting values of R to A1W12

module shiftRA1(mul_a1_w12,clk,Bus_A1,PA1,fpga_reset,msr1);
    input mul_a1_w12, fpga_reset,msr1;
    input clk;
    input PA1;
    output reg Bus_A1;
    always@ (posedge clk)
    begin
         if(fpga_reset) begin
	       Bus_A1 <= 0;end
         else if (mul_a1_w12 && msr1) begin
               Bus_A1 <= PA1; 
                          end
                
    end
endmodule
