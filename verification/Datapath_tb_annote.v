`timescale 10ns/1ns
module Datapath_tb();

reg clk,reset,input_ready;
reg [0:31] data_in;
wire done,  input_taken;
wire [4:0] Dig; 
//wire [7:0] maximum;
integer test_no,true_no;
integer fp,fp1,p;
integer fp2,fp22;
integer accuracy;
integer Error;
wire take_input;
reg [255:0] image_data256;
integer true_output;
reg stop;

  top_module T1(clk, reset, input_ready, data_in,  Dig, done,input_taken,take_input);

initial
begin
        $sdf_annotate ("delays.sdf" , Datapath_tb.T1,,"sdf.log","MAXIMUM" );
end

initial
begin
clk=1'b0;
input_ready=1'b0;
true_no=0;
stop=1'b0;
accuracy=0;
p=0;
data_in=32'd0;
Error=0;
//start=1i'b1;
reset=1'b1;#1000;
reset=1'b0;#220;
#3;

//fp = $fopen("image_test_data.txt", "r");
//fp2= $fopen("original_output.txt", "r");
//test_no=1;
//data_in=32'b00011111100000000111111111000000; #15;
//data_in=32'b11000000110000000000000011000000; #15;
//data_in=32'b00000001110000000000000111000000; #15;
//data_in=32'b00000111100000000000111111110000; #15;
//data_in=32'b00000000111110000000000000011110; #15;
//data_in=32'b00000111100001100000011000000111; #15;
//data_in=32'b00000110000000110000001111000111; #15;
//data_in=32'b00000000111111110000000000011100; #15;
//input_ready=1'b0;#15;
end

/*for(p=0;p<2;p=p+1)
begin
start=1'b1;
reset=1'b1;#30;
reset=1'b0;#22;
fp1 = $fscanf(fp, "%b\n", image_data256);
fp22= $fscanf(fp2, "%d\n", true_output );
end */

initial
begin
	fp = $fopen("image_test_data.txt", "r");
	fp2= $fopen("original_output.txt", "r");
	fp1 = $fscanf(fp, "%b\n", image_data256);
	fp22= $fscanf(fp2, "%d\n", true_output );
	test_no=1;
end

always@(negedge clk)
begin
	if(input_taken==0 && stop==0 && take_input==1)
	begin
    		if(done==0)
		begin
            		data_in<=image_data256[255:224];
                        //data_in <= 32'hFFFFFFFF;
           		image_data256<={image_data256[223:0],{(32){1'b0}}};
            		input_ready<=1;
        	end
	end
	else
	begin
		input_ready<=0;
	end
end

always@(posedge done)
begin
	if (true_output==Dig)
	begin
		true_no=true_no+1;
    		if(! $feof(fp))
		begin
       			 $display("True_No <%d>",true_no);
        		 $display("Test_NO <%d>",test_no);
        		 $display("True_label <%d>", true_output);
     		end
		else
		begin
        		stop<=1;
     		end
	end
	else
	begin
		Error<=Error+1;
	end

	accuracy=(true_no*100/test_no);
	fp1 = $fscanf(fp, "%b\n", image_data256);
	fp22= $fscanf(fp2, "%d\n", true_output );
	test_no=test_no+1;
	//start=1'b1;
	reset=1'b1;#300;
	reset=1'b0;#50;


end

always #5 clk=~clk;

endmodule
