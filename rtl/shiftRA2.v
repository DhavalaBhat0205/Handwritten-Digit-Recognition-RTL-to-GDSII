


//Module for shifting values of R to A1W12
module shiftRA2(mula2_w23,clk,ms1,Bus_A2,PA2,fpga_reset);
//module shiftR2(mula2_w23,clk,Bus_A2,Bus_W23,Bus_A2W23,PA2,PW23,MRes,fpga_reset,counter_3);
    input mula2_w23, fpga_reset;
    input clk;
    input [16:0] PA2;
    input ms1;
    output reg [16:0] Bus_A2;
    always@ (posedge clk)
    begin
         if(fpga_reset) begin
	       Bus_A2 <= 0;         end
         else if (mula2_w23 && ms1 ) begin
               Bus_A2 <= PA2; 
                                    end                
    end
endmodule
