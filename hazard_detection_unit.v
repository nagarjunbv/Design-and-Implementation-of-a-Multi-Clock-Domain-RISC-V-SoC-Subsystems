`timescale 1ns / 1ps


module hazard_detection_unit(src_reg_1_addr,src_reg_2_addr,    /// iinput
                              dest_reg_addr_ex,dest_reg_addr_mem,dest_reg_addr_wb, // in
                              opcode_ex_stage, //// in
                              mul_start_ex,
                              mul_busy,mul_done, /// in 
                              mem_en_mem_stage,   /// in  from mem stage 
                              branch_predictor_result_if,
                              branch_result_ex,
                              
                              alu_src_1,alu_src_2,   /// out 
                              mem_src_1,mem_src_2,
                              wb_src_1,wb_src_2,
                              stall_pc,
                              stall_if_id_pipe,
                              stall_id_ex_pipe,
                              flush_pc,
                              flush_if_id_pipe,
                              flush_id_ex_pipe
                              
                               );
                               
                               
//input clk,rst;
input [4:0] src_reg_1_addr,src_reg_2_addr;
input [4:0] dest_reg_addr_ex,dest_reg_addr_mem;
input [4:0]dest_reg_addr_wb;
input [6:0]opcode_ex_stage;
input  mul_busy,mul_done;
input mem_en_mem_stage;
input mul_start_ex;
input branch_predictor_result_if;
input branch_result_ex;






output reg alu_src_1,alu_src_2;
output reg mem_src_1,mem_src_2;
output reg wb_src_1,wb_src_2;
output reg stall_pc;
output reg stall_if_id_pipe;
output reg stall_id_ex_pipe;
output reg flush_pc;
output reg flush_if_id_pipe;
output reg flush_id_ex_pipe;


//// wire reg decleration

reg [3:0] count;



//// flush logic

always@(*)
begin
                         
                            if(branch_result_ex ^ branch_predictor_result_if )   /// 
                               begin
                               flush_pc          = 1'b1;       
                               flush_if_id_pipe  = 1'b1; 
                               flush_id_ex_pipe  = 1'b1;
                               
                               end      
                            else
                               begin
                               flush_pc          = 1'b0;       
                               flush_if_id_pipe  = 1'b0; 
                               flush_id_ex_pipe  = 1'b0;
   
                           end  
                         
                      
                         


end






always@(*)
begin

                              
//alu_src_1           = 1'b0;  
//alu_src_2           = 1'b0;        
//mem_src_1           = 1'b0;
//mem_src_2           = 1'b0;          
//wb_src_1            = 1'b0;
//wb_src_2            = 1'b0;            
//stall_pc            = 1'b0;                   
//stall_if_id_pipe    = 1'b0;             
//stall_id_ex_pipe    = 1'b0;             
             


                     if(mul_start_ex && ~mul_done)
                 
                              begin
                              stall_pc            = 1'b1;    
                              stall_if_id_pipe    = 1'b1;    
                              stall_id_ex_pipe    = 1'b1;
                              end
                               
                       
                      else if(mul_done) 
                          begin
                          stall_pc            = 1'b0;     
                          stall_if_id_pipe    = 1'b0;     
                          stall_id_ex_pipe    = 1'b0;     
                          end        
                              
                      else
                          begin
                          stall_pc            = 1'b0;     
                          stall_if_id_pipe    = 1'b0;     
                          stall_id_ex_pipe    = 1'b0; 
                          end   


     case(opcode_ex_stage)
    
    //   
    
     
     
     7'b0110011 ,
     7'b1100011: /// rtype
                     begin
       
                            if(src_reg_1_addr == dest_reg_addr_ex && dest_reg_addr_ex != 5'b00000)
                                begin
                                alu_src_1 = 1'b1;
                                end
                                
                           else if(src_reg_1_addr ==  dest_reg_addr_mem && dest_reg_addr_mem != 5'b00000)
                                begin
                                mem_src_1 = 1'b1;
                                end 
                                
                           else if(src_reg_1_addr == dest_reg_addr_wb && dest_reg_addr_wb !=5'b00000)
                                begin
                                
                                wb_src_1 = 1'b1;
                                end 
                           
                           else
                               begin
                               alu_src_1 =1'b0;
                               mem_src_1 = 1'b0;
                               wb_src_1  = 1'b0;
                               
                               end
                           
                           
                          if(src_reg_2_addr == dest_reg_addr_ex && dest_reg_addr_ex != 5'b00000)
                                begin
                                alu_src_2 = 1'b1;
                                end
                                
                           else if(src_reg_2_addr ==  dest_reg_addr_mem && dest_reg_addr_mem != 5'b00000)
                                begin
                                mem_src_2 = 1'b1;
                                end 
                                
                           else if(src_reg_2_addr == dest_reg_addr_wb && dest_reg_addr_wb !=5'b00000)
                                begin
                                
                                wb_src_2 = 1'b1;
                                end 
                           
                           else
                               begin
                               alu_src_2 =1'b0;
                               mem_src_2 = 1'b0;
                               wb_src_2  = 1'b0;
                               
                               end 

                     end
                         
                         
                        
     7'b0010011:   // i type alu only       
                begin
                      if(src_reg_1_addr == dest_reg_addr_ex && dest_reg_addr_ex != 5'b00000)
                                begin
                                alu_src_1 = 1'b1;
                                alu_src_2 = 1'b0;
                                end
                                
                           else if(src_reg_1_addr ==  dest_reg_addr_mem && dest_reg_addr_mem != 5'b00000)
                                begin
                                mem_src_1 = 1'b1;
                                mem_src_2 = 1'b0;
                                end 
                                
                           else if(src_reg_1_addr == dest_reg_addr_wb && dest_reg_addr_wb !=5'b00000)
                                begin
                                
                                wb_src_1 = 1'b1;
                                wb_src_2 = 1'b0;
                                end 
                           
                           else
                               begin
                               alu_src_1 =1'b0;
                               mem_src_1 = 1'b0;
                               wb_src_1  = 1'b0;
                               alu_src_2 = 1'b0;
                               mem_src_2 = 1'b0;
                               wb_src_2 = 1'b0;
                               
                               end
                
                
                
                end             
                        
                        
                        
 //         7'b1100011,  /// branch 
   //       7'b1101111:  /// jump                  
                        
                     

      7'b0000011:begin    /// load operation 
            
                 if(src_reg_1_addr == dest_reg_addr_ex && dest_reg_addr_ex != 5'b00000)
                     begin
                      stall_pc            = 1'b1;                   
                      stall_if_id_pipe    = 1'b1;             
                      stall_id_ex_pipe    = 1'b1;
                                            
                            if(mem_en_mem_stage)
                               begin
                               stall_pc            = 1'b0;                   
                               stall_if_id_pipe    = 1'b0;             
                               stall_id_ex_pipe    = 1'b0;
                                      
                                      if(src_reg_1_addr == dest_reg_addr_ex && dest_reg_addr_ex != 5'b00000)
                                          begin
                                          mem_src_1 = 1'b1; 
                                          mem_src_2 = 1'b0;
                                          end
                                       else 
                                           begin
                                           mem_src_1 = 1'b0;
                                           mem_src_2 = 1'b0;
                                           end
  
                               end    
                 
                        end

                 end


       
                     
                        
                 
                 
                 
            




                
           


    default:
            begin
            alu_src_1           = 1'b0;  
            alu_src_2           = 1'b0;        
            mem_src_1           = 1'b0;
            mem_src_2           = 1'b0;          
            wb_src_1            = 1'b0;
            wb_src_2            = 1'b0;            
            stall_pc            = 1'b0;                   
            stall_if_id_pipe    = 1'b0;             
            stall_id_ex_pipe    = 1'b0;             
 
         
            end

     endcase

    


end


endmodule
