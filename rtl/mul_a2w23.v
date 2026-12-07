

//Module for calculating Res = A*B
module mul_a2w23(A2,W23,RM,A2W23,clk,ms2,ms3, mula2_w23,fpga_reset);
//module mul_a2w23(A2,W23,A2W23,MRes,clk,mula2_w23,counter_3,fpga_reset);
    input clk,mula2_w23,fpga_reset;
    input signed [16:0] A2;
    input signed [7:0] W23;
    input ms3;
    input [4:0] ms2;
    input signed [25:0] A2W23;
    output reg signed [25:0] RM;
    reg signed [25:0] Res;
    always @(posedge clk) begin
       if(fpga_reset) begin
               RM<=26'd0;
               Res<=0; end
       else if(mula2_w23) begin
            if(ms3==0) begin
                  case(ms2)
                     5'd1:    Res <=25'd0;
	             5'd2:    if (W23[0]==1'd1) Res <= Res +{{9{A2[16]}},A2};
                     5'd3:    if (W23[1]==1'd1) Res <= Res +({{8{A2[16]}},A2}<<1);
                     5'd4:    if (W23[2]==1'd1) Res <= Res +({{7{A2[16]}},A2}<<2);
                     5'd5:    if (W23[3]==1'd1) Res <= Res +({{6{A2[16]}},A2}<<3);
                     5'd6:    if (W23[4]==1'd1) Res <= Res +({{5{A2[16]}},A2}<<4);
                     5'd7:    if (W23[5]==1'd1) Res <= Res +({{4{A2[16]}},A2}<<5);
                     5'd8:    if (W23[6]==1'd1) Res <= Res +({{3{A2[16]}},A2}<<6);
                     5'd9:    if (W23[7]==1'd1) Res <= Res -({{2{A2[16]}},A2}<<7);
             //  Res7 <= (W23[7]==1)?({{2{Twos_complement[16]}},Twos_complement}<<7):(0); 
                 endcase
            end
            else if(ms3) begin
                   RM <=A2W23+(Res) ;
            end
        end
     end
/*//c = a + {{2{b[5]}}, b};

        end
         
        if(mula2_w23)
             if (couounter_3 == 7) begin
                   counter_2<=counter2+1; counter_3<=0;  end
             else  counter_3 <= counter_3+1;
    end
    mul3 mull1(.A2(A2),.W23(W23[counter_3]),.Bus_A2W23(Bus_A2W23),.Res(Res),.clk(clk),.counter_3(counter_3));
*/  
endmodule

