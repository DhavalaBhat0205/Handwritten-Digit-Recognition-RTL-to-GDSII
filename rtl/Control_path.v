module Control_path( load_all ,input_ready, take_input, mul_a1_w12,   lk_1,
                     mula2_w23,   lk_2, findmax,
                     clk,
                     weights_loaded,input_taken,
                     mul_1_done, lk_1_done,
                     mul_2_done, lk_2_done,
                     found_max,fpga_reset,fpga_reset_done, done, reset);

   input   clk, reset;
   output reg fpga_reset;
   output reg load_all, take_input, mul_a1_w12,   lk_1,
           mula2_w23,   lk_2, findmax, fpga_reset_done, done;
   
   input             input_ready, weights_loaded, input_taken,
                     mul_1_done, lk_1_done,
                     mul_2_done, lk_2_done,
                     found_max;
   reg [3:0] state;
   parameter S0=4'b0000,   S1=4'b0001,   S2=4'b0010,   S3=4'b0011,   S4=4'b0100,
             S5=4'b0101,   S6=4'b0110,   S7=4'b0111,   S8=4'b1000,   S9=4'b1001, S10=4'b1010;
//fpga_reset should be
   always @(posedge clk, posedge reset ) begin
             if(reset) 
                  fpga_reset <= 1; 
             else
                  fpga_reset <= 0;
   end

   always @(posedge clk)
     begin
         case(state)
             S0:    if (fpga_reset) state <= S1;    else state<=S1;
             S1:    if (fpga_reset==0 && weights_loaded==1)  begin  fpga_reset_done<=1; state <= S2; end 
             S2:    if (fpga_reset) state <= S1;  else if (input_taken)       state <= S3;  
             S3:    if (fpga_reset) state <= S1;  else if (mul_1_done)        state <= S4;   
             S4:    if (fpga_reset) state <= S1;  else if (lk_1_done)         state <= S5;
             S5:    if (fpga_reset) state <= S1;  else if (mul_2_done)        state <= S6;
             S6:    if (fpga_reset) state <= S1;  else if (lk_2_done)         state <= S7;
             S7:    if (fpga_reset) state <= S1;  else if (found_max)         state <= S8;
             S8:    if (fpga_reset) state <= S1;  
             default:    state <= S0;
         endcase
     end
    always  @(state)
       begin
           case(state)

             S0:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=0; done<=0;   end

             S1:    begin  load_all<=1;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=0;  done<=0;   end

             S2:    begin  load_all<=0;  take_input<=1;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=0;  done<=0;   end
 
             S3:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=1;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=0;  done<=0;   end

             S4:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=0;   lk_1<=1; mula2_w23<=0;  lk_2<=0; findmax<=0;  done<=0;   end

             S5:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=1;  lk_2<=0; findmax<=0;  done<=0;   end

             S6:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=1; findmax<=0;  done<=0;   end

             S7:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=1;  done<=0;   end

             S8:    begin  load_all<=0;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=0;  done<=1;   end

             default:   begin load_all<=1;  take_input<=0;   mul_a1_w12<=0;   lk_1<=0; mula2_w23<=0;  lk_2<=0; findmax<=0; done<=0; end
           endcase
      end

endmodule
