
module Leaky_relu2(A33,Z3,lk_2,clk,fpga_reset);
    output reg [25:0] A33;
    input signed [25:0] Z3;
    input lk_2,clk,fpga_reset;
    always@(posedge clk)
    begin
    if(fpga_reset)
             A33 <= 17'd0;

     else if(lk_2) begin
           if(Z3[25]==1'b1)
               A33 <= {Z3>>>5};
           else
               A33 <= Z3;
       end
    end
endmodule
