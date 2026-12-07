


//Module for shifting values of R to A1W12
module shiftR2(mula2_w23,clk,ms1,Bus_W23,Bus_A2W23,PW23,RM,fpga_reset,initialA2W23,mult2);
//module shiftR2(mula2_w23,clk,Bus_A2,Bus_W23,Bus_A2W23,PA2,PW23,MRes,fpga_reset,counter_3);
    input mula2_w23, fpga_reset;
    input clk;
    input [7:0] PW23;
    input [4:0] mult2;
    input ms1;
    input [25:0] RM;
    input [25:0] initialA2W23;
    output reg [7:0] Bus_W23;
    output reg [25:0] Bus_A2W23;
    reg [4:0] temp;
    always@ (posedge clk)
    begin
         if(fpga_reset) begin
               temp<=0;
	       Bus_W23 <= 0; Bus_A2W23 <=26'd0; end
         else if (mula2_w23 && ms1 && temp==mult2) begin
            Bus_W23 <= PW23; Bus_A2W23 <=initialA2W23; temp<=temp+1;
                                                    end
         else if (mula2_w23 && ms1) begin
                Bus_W23 <= PW23; Bus_A2W23 <=RM; 
                                                   end                   
    end
          
endmodule
