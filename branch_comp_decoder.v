`timescale 1ns / 1ps



module branch_comp_decoder(opcode,fun3,operation);
input [6:0]opcode;
input [2:0]fun3;

output reg [2:0]operation;



always@(*)
begin



     if(opcode==7'b1100011)
             begin
             
             operation = fun3;
             
             end
             
     else if(opcode==7'b1101111)  
           begin
           
           operation = 3'b011;
            
           end      
             
             

       else
           begin
           
           operation = 3'b010;
           
           end


end



endmodule
