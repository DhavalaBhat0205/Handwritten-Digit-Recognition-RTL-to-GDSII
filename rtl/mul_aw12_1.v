
//Module for calculating Res = A*B

module mul_aw12_1(mul_a1_w12,clk,A1,W12,A1W12,R,fpga_reset,msr2);
    input mul_a1_w12,fpga_reset,msr2;
    input clk;
    input  A1;
    input  [7:0] W12;
    input  [16:0] A1W12;
    output reg signed [16:0] R;
    reg i=1;
//    reg [7:0] i; 
    always@ (posedge clk)
    begin 
         if(fpga_reset)
               R<=0;
         else if (mul_a1_w12 && A1 && msr2)begin
               R <= A1W12 + {{9{W12[7]}},W12};  end
         else if (mul_a1_w12 && msr2)
               R <= A1W12;
//{{9{B12[0][7]}},B12[0]}
 
    end
endmodule
