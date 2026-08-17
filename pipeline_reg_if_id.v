`timescale 1ns / 1ps

module pipeline_reg_if_id(clk,rst,flush_if_id,en_if_id,    /// reg control signals
                           pc_pluse4_in,pc_in,instruction_in, /// in 
                           pc_pluse4_out, pc_out,instruction_out); /// out 

input wire clk,rst,flush_if_id,en_if_id;
input wire [31:0]pc_pluse4_in,pc_in, instruction_in;
output reg [31:0]pc_pluse4_out,pc_out;
output wire [31:0]instruction_out;


assign instruction_out = (flush_if_id)?32'b0:(en_if_id)?instruction_out:instruction_in;


always @(posedge clk or posedge rst) 
begin
        if (rst) 
        begin
            pc_pluse4_out       <= 32'd0;
            pc_out              <= 32'd0;
 
        end
        else if (flush_if_id)
         begin
            pc_pluse4_out       <= 32'd0;
            pc_out              <= 32'd0;
      
        end
        else if (!en_if_id)    /// active low enable  en 0 --> out<= in
                                            /////    en 1 --> out<= out  // stall 
        begin
            pc_pluse4_out       <= pc_pluse4_in;
            pc_out              <= pc_in;
      
        end
    end


                           
endmodule


