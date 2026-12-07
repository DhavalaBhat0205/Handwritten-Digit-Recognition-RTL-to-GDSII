module Leaky_relu(A22,Z2,lk_1,clk,fpga_reset);
    output reg [16:0] A22;
    input signed [16:0] Z2;
    input lk_1,clk,fpga_reset;
    always@(posedge clk)
    begin
         if(fpga_reset)
                 A22 <= 17'd0;
         else if (lk_1) begin
             if(Z2[16]==1'b1)
                 A22 <= {Z2>>>5};
             else
                 A22 <= Z2;
          end
    end
endmodule
