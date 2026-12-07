module top_module(clk, reset, input_ready, data_in, Dig, done,input_taken,take_input);

input clk,reset, input_ready;
output done,input_taken;
output take_input;
output [4:0] Dig;
input [0:31] data_in;

wire load_all, mul_a1_w12,   lk_1,
                     mula2_w23, lk_2, findmax,
                     
                     weights_loaded,
                     mul_1_done, lk_1_done,
                     mul_2_done, lk_2_done,
                     found_max,fpga_reset,fpga_reset_done ; 


/*

reg clk,reset,input_ready;
reg [0:31] data_in;
//reg start;
wire done, stop_input, ready_to_receive_in;
wire [4:0] Dig;
wire [7:0] maximum;
wire output_state;
integer test_no,true_no;
integer fp,fp1,p;
integer fp2,fp22;
integer accuracy;
integer Error;

reg [255:0] image_data256;
integer true_output;
reg stop;
*/

   Datapath DP(load_all,input_ready, take_input, mul_a1_w12,   lk_1,
                     mula2_w23, lk_2, findmax, data_in,
                     clk,
                     weights_loaded,input_taken,
                     mul_1_done, lk_1_done,
                     mul_2_done, lk_2_done,
                     found_max,fpga_reset,fpga_reset_done,Dig);

   Control_path CP( load_all ,input_ready, take_input, mul_a1_w12,   lk_1,
                     mula2_w23,   lk_2, findmax,
                     clk,
                     weights_loaded,input_taken,
                     mul_1_done, lk_1_done,
                     mul_2_done, lk_2_done,
                     found_max,fpga_reset,fpga_reset_done, done, reset);



endmodule
