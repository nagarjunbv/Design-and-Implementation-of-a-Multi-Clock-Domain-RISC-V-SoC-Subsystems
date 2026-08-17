
`timescale 1ns / 1ps

module control_unit(clk,rst,///in 
                    opcode,fun7,fun3,  // input
                    rd_reg , /////   dest reg adddress
                    rs2_reg, /// src reg 2 adddresss 
                    csr_wen,  /// csr write enable 
                    csr_operation, //// csr operation 
                    src_mux_sel_1,src_mux_sel_2,start_mul,mulh_mul,  /// ex stage controlsignal
                    alu_out_sel, //// ex stage control signal 
                    alu_operation,//// ex stagge alu operation 
                    pc4_sel,     /// ex sstage 
                    extender_mem, /// 32 to 16 or 8 
                    dmem_en,dmem_wr,   /// mem stage control signal
                    alu_dmem_sel, ////   mem stge control to select alu out or mem out
                    wen_reg_file,  /// write back control 
                    rd_reg_out,   //// destination reg address  
                    extend_wb ,  ///  to select 1 byte, 2byte , word data 000 is for word 
                    inst_complete_wb // make 1 when instruction completed 
                     );
input  clk,rst;
input [6:0]opcode,fun7;
input [2:0]fun3;
input [4:0]rd_reg;
input [4:0]rs2_reg;

output reg csr_wen;
output reg [1:0]csr_operation;
output reg [1:0] src_mux_sel_1,src_mux_sel_2;
output reg start_mul,mulh_mul;
output reg alu_out_sel;
output reg [3:0]alu_operation;
output reg pc4_sel;
output reg [1:0]extender_mem;
output reg dmem_en,dmem_wr;
output reg alu_dmem_sel;
output reg wen_reg_file; 
output reg [4:0]rd_reg_out;
output reg [2:0]extend_wb; 
output reg inst_complete_wb;              
                     
/////// 
always@(*)

begin


           csr_wen=1'b0; 
           csr_operation=1'b0; 
           src_mux_sel_1 =2'd2;    
           src_mux_sel_2=2'd3;
           alu_operation=4'b0000;     
           start_mul=1'b0;         
           mulh_mul=1'b0;          
           alu_out_sel=1'b0;
           pc4_sel=1'b0;
           extender_mem=2'b00;                
           dmem_en=1'b0;           
           dmem_wr=1'b0;           
           alu_dmem_sel=1'b0;      
           wen_reg_file=1'b0;      
           rd_reg_out=5'd0;  
           extend_wb=3'd0;
           inst_complete_wb=1'b0;
 
     case(opcode)   //////   level 1 start 
          7'b0110011: begin     /////       all r type 
                                  ////      opcode  0110011 add,sub,and,or,xor,sll ,SRL ,sra,slt, sltu,mul , mulh 
                                  
                       case(fun7)     ///// level 2                 
                       7'b0000000,7'b0100000:     
                               begin
                               src_mux_sel_1 =2'd0;
                               src_mux_sel_2=2'd0;
                               start_mul=1'b0;
                               mulh_mul=1'b0;
                               alu_operation={fun7[5],fun3};           
                               alu_out_sel=1'b0;
                               pc4_sel=1'b0;
                               extender_mem=2'b00;  
                               dmem_en=1'b0;
                               dmem_wr=1'b0;               
                               alu_dmem_sel=1'b0;                                                               
                               wen_reg_file=1'b1;
                               rd_reg_out=rd_reg;
                               extend_wb=3'd0; 
                               inst_complete_wb=1'b1;
                               end
                       7'b0000001:  
                              begin
                                   case(fun3)   //// level 3     ///   mul   
                                            3'b000: 
                                                    begin
                                                    src_mux_sel_1 =2'b0;
                                                    src_mux_sel_2=2'b0; 
                                                    start_mul=1'b1;     
                                                    mulh_mul=1'b0; 
                                                    alu_operation={fun7[5],fun3};        
                                                    alu_out_sel=1'b1; 
                                                    pc4_sel=1'b0;
                                                    extender_mem=2'b00;  
                                                    dmem_en=1'b0;       
                                                    dmem_wr=1'b0;       
                                                    alu_dmem_sel=1'b0;  
                                                    wen_reg_file=1'b1;
                                                    rd_reg_out=rd_reg;
                                                    inst_complete_wb=1'b1;
                                                    end  
                                            
                                            3'b001:               /// mulh                 
                                                    begin                       
                                                    src_mux_sel_1 =2'b0;       
                                                    src_mux_sel_2=2'b0;        
                                                    start_mul=1'b1;            
                                                    mulh_mul=1'b1; 
                                                    alu_operation={fun7[5],fun3};               
                                                    alu_out_sel=1'b1;
                                                    pc4_sel=1'b0; 
                                                    extender_mem=2'b00;         
                                                    dmem_en=1'b0;              
                                                    dmem_wr=1'b0;              
                                                    alu_dmem_sel=1'b0;         
                                                    wen_reg_file=1'b1;
                                                    rd_reg_out=rd_reg;
                                                    inst_complete_wb=1'b1;         
                                                    end                         
                                            
                                            default:
                                                    begin
                                                    src_mux_sel_1 =2'd2;   
                                                    src_mux_sel_2=2'd3;    
                                                    start_mul=1'b0;        
                                                    mulh_mul=1'b0; 
                                                    alu_operation=4'b0000;           
                                                    alu_out_sel=1'b0;
                                                    pc4_sel=1'b0; 
                                                    extender_mem=2'b00;     
                                                    dmem_en=1'b0;          
                                                    dmem_wr=1'b0;          
                                                    alu_dmem_sel=1'b0;     
                                                    wen_reg_file=1'b0;
                                                    rd_reg_out=5'd0; 
                                                    extend_wb=3'd0;
                                                    inst_complete_wb=1'b0;    
                                                    end    
                                                                                      
                                   endcase    ///// level 3 end   
                              end        
                               
                               
                         default:
                               begin                                
                               src_mux_sel_1 =2'd2;
                               src_mux_sel_2=2'd3;
                               start_mul=1'b0;
                               mulh_mul=1'b0;  
                               alu_operation=4'b0000;             
                               alu_out_sel=1'b0;
                               pc4_sel=1'b0; 
                               extender_mem=2'b00;
                               dmem_en=1'b0;
                               dmem_wr=1'b0;               
                               alu_dmem_sel=1'b0;                                                               
                               wen_reg_file=1'b0;
                               rd_reg_out=5'b0;
                               extend_wb=3'd0;   
                               inst_complete_wb=1'b0; 
                               end 
                                 
                                 
                                                           
                       endcase    ///// level 2 end   
                       end
                       
            7'b0010011:      // ////   i type  -- alu related 
                       begin
                            src_mux_sel_1 =2'd0;   
                            src_mux_sel_2=2'd1;    
                            start_mul=1'b0;        
                            mulh_mul=1'b0; 
                            alu_operation={fun7[5],fun3};           
                            alu_out_sel=1'b0; 
                            pc4_sel=1'b0;  
                            extender_mem=2'b00;   
                            dmem_en=1'b0;          
                            dmem_wr=1'b0;          
                            alu_dmem_sel=1'b0;     
                            wen_reg_file=1'b1;     
                            rd_reg_out=rd_reg;
                            extend_wb=3'd0;   
                            inst_complete_wb=1'b1;                    
                       
                        end
                       
                       
           7'b0000011: ///    i type   --- load instruction 
                       begin
                            case(fun3)
                            3'b010:  /// LW  rd <-  M[rs1 + immm ]
                                   begin
                                   src_mux_sel_1 =2'd0; 
                                   src_mux_sel_2=2'd1;  
                                   start_mul=1'b0;      
                                   mulh_mul=1'b0; 
                                   alu_operation={4'd0};         
                                   alu_out_sel=1'b0; 
                                   pc4_sel=1'b0;
                                   extender_mem=2'b00;   
                                   dmem_en=1'b1;        
                                   dmem_wr=1'b0;        
                                   alu_dmem_sel=1'b1;   
                                   wen_reg_file=1'b1;   
                                   rd_reg_out=rd_reg;  
                                   extend_wb=3'd0;
                                   inst_complete_wb=1'b1;    
                                   end
                                   
                            3'b001: /// LH   rd <-    M[rs1 + immm ] [15:0] sign extendet to 32 bit 
                                   begin
                                   src_mux_sel_1 =2'd0;       
                                   src_mux_sel_2=2'd1;        
                                   start_mul=1'b0;            
                                   mulh_mul=1'b0; 
                                   alu_operation={4'd0};               
                                   alu_out_sel=1'b0;
                                   pc4_sel=1'b0;
                                   extender_mem=2'b00;          
                                   dmem_en=1'b1;              
                                   dmem_wr=1'b0;              
                                   alu_dmem_sel=1'b1;         
                                   wen_reg_file=1'b1;         
                                   rd_reg_out=rd_reg;
                                   extend_wb=3'd1;    
                                   inst_complete_wb=1'b1;                                        
                                   end     
                                   
                            3'b000: ////  LB rd <- M[rs1 + immm ] [7:0] sign extendet to 32 bit 
                                   begin
                                   src_mux_sel_1 =2'd0;       
                                   src_mux_sel_2=2'd1;        
                                   start_mul=1'b0;            
                                   mulh_mul=1'b0;  
                                   alu_operation={4'd0};              
                                   alu_out_sel=1'b0;
                                   pc4_sel=1'b0; 
                                   extender_mem=2'b00;         
                                   dmem_en=1'b1;              
                                   dmem_wr=1'b0;              
                                   alu_dmem_sel=1'b1;         
                                   wen_reg_file=1'b1;         
                                   rd_reg_out=rd_reg;
                                   extend_wb=3'd2;       
                                   inst_complete_wb=1'b1;                                                        
                                   end        
                          
                          3'b101: ////  LHU rd <- M[rs1 + immm ] [15:0] zero extended extendet to 32 bit 
                                   begin
                                   src_mux_sel_1 =2'd0;       
                                   src_mux_sel_2=2'd1;        
                                   start_mul=1'b0;            
                                   mulh_mul=1'b0; 
                                   alu_operation={4'd0};               
                                   alu_out_sel=1'b0; 
                                   pc4_sel=1'b0;
                                   extender_mem=2'b00;        
                                   dmem_en=1'b1;              
                                   dmem_wr=1'b0;              
                                   alu_dmem_sel=1'b1;         
                                   wen_reg_file=1'b1;         
                                   rd_reg_out=rd_reg;
                                   extend_wb=3'd3;      
                                   inst_complete_wb=1'b1;                                                         
                                   end           
                                    
                         3'b100: ////  LBU rd <- M[rs1 + immm ] [7:0] zer0 extendet to 32 bit 
                                   begin
                                   src_mux_sel_1 =2'd0;       
                                   src_mux_sel_2=2'd1;        
                                   start_mul=1'b0;            
                                   mulh_mul=1'b0;
                                   alu_operation={4'd0};                
                                   alu_out_sel=1'b0;
                                   pc4_sel=1'b0; 
                                   extender_mem=2'b00;           
                                   dmem_en=1'b1;              
                                   dmem_wr=1'b0;              
                                   alu_dmem_sel=1'b1;         
                                   wen_reg_file=1'b1;         
                                   rd_reg_out=rd_reg;
                                   extend_wb=3'd4;       
                                   inst_complete_wb=1'b1;                                                        
                                   end           
                                    
                                    
                      default:  begin
                                   src_mux_sel_1 =2'd2;       
                                   src_mux_sel_2=2'd3;        
                                   start_mul=1'b0;            
                                   mulh_mul=1'b0;
                                   alu_operation=4'b0000;                
                                   alu_out_sel=1'b0;
                                   pc4_sel=1'b0;
                                   extender_mem=2'b00;            
                                   dmem_en=1'b1;              
                                   dmem_wr=1'b0;              
                                   alu_dmem_sel=1'b1;         
                                   wen_reg_file=1'b1;         
                                   rd_reg_out=rd_reg;
                                   extend_wb=3'd4;
                                   inst_complete_wb=1'b0;
                                end            
                           endcase
                       end            
                       
                       
                       
         7'b1100111: ////  jlr PC <- r1 + immm, rd <- pc + 4  
                    begin
                    src_mux_sel_1 =2'd0;       
                    src_mux_sel_2=2'd1;        
                    start_mul=1'b0;            
                    mulh_mul=1'b0;
                    alu_operation={fun7[5],fun3};                
                    alu_out_sel=1'b0;
                    pc4_sel=1'b1;
                    extender_mem=2'b00;            
                    dmem_en=1'b1;              
                    dmem_wr=1'b0;              
                    alu_dmem_sel=1'b1;         
                    wen_reg_file=1'b1;         
                    rd_reg_out=rd_reg;
                    extend_wb=3'd4;
                    inst_complete_wb=1'b0;           
                    end 
                    
          7'b0100011 : 
                     begin
                    
                     case(fun3) /// all stype  ---   SW, SH, SB 
                     3'b010:  /// SW  rs2 - > M [rs1 + imm ]
                            begin
                            src_mux_sel_1 =2'd0;       
                            src_mux_sel_2=2'd1;        
                            start_mul=1'b0;            
                            mulh_mul=1'b0;
                            alu_operation=4'b0000;                
                            alu_out_sel=1'b0;
                            pc4_sel=1'b0;
                            extender_mem=2'b00;            
                            dmem_en=1'b1;              
                            dmem_wr=1'b1;              
                            alu_dmem_sel=1'b0;         
                            wen_reg_file=1'b0;         
                            rd_reg_out=rs2_reg;
                            extend_wb=3'd0;
                            inst_complete_wb=1'b1;
                            end  
                                   
                     3'b001 :  ///  SH    rs2[15:0]  -->  M[ rs1+imm]
                             begin
                             src_mux_sel_1 =2'd0;       
                             src_mux_sel_2=2'd1;        
                             start_mul=1'b0;            
                             mulh_mul=1'b0;
                             alu_operation=4'b0000;                
                             alu_out_sel=1'b0;
                             pc4_sel=1'b0;
                             extender_mem=2'b01;            
                             dmem_en=1'b1;              
                             dmem_wr=1'b1;              
                             alu_dmem_sel=1'b1;         
                             wen_reg_file=1'b1;         
                             rd_reg_out=rs2_reg;
                             extend_wb=3'd0;
                             inst_complete_wb=1'b1;
                             end    
                    
                    3'b000 :  ///  SB    rs2[7:0]  -->  M[ rs1+imm]
                             begin
                             src_mux_sel_1 =2'd0;       
                             src_mux_sel_2=2'd1;        
                             start_mul=1'b0;            
                             mulh_mul=1'b0;
                             alu_operation=4'b0000;                
                             alu_out_sel=1'b0;
                             pc4_sel=1'b0;
                             extender_mem=2'b10;            
                             dmem_en=1'b1;              
                             dmem_wr=1'b1;              
                             alu_dmem_sel=1'b1;         
                             wen_reg_file=1'b1;         
                             rd_reg_out=rs2_reg;
                             extend_wb=3'd0;
                             inst_complete_wb=1'b1;
                             end
                             
                    default: begin
                             src_mux_sel_1 =2'd2;       
                             src_mux_sel_2=2'd3;        
                             start_mul=1'b0;            
                             mulh_mul=1'b0;
                             alu_operation=4'b0000;                
                             alu_out_sel=1'b0;
                             pc4_sel=1'b0;
                             extender_mem=2'b00;            
                             dmem_en=1'b0;              
                             dmem_wr=1'b0;              
                             alu_dmem_sel=1'b0;         
                             wen_reg_file=1'b0;         
                             rd_reg_out=5'b00000;
                             extend_wb=3'd0;
                             inst_complete_wb=1'b0;
                    
                    
                    
                             end         
                  endcase  
                  end              
              7'b1100011: //// all branch instruction 
                         case(fun3) 
                                  
                        3'b000,
                        3'b001,
                        3'b100,
                        3'b101,
                        3'b110,
                        3'b111: //// BEQ,BNE,BLT,BGE,BLTU,BGEU  , 
                        /// if(rs1== rs2), pc=pc+imm ,if(rs1!= rs2),<,>=,<(unsign),>=(unsigned)
                                   begin
                                    src_mux_sel_1 =2'd1;       
                                    src_mux_sel_2=2'd1;        
                                    start_mul=1'b0;            
                                    mulh_mul=1'b0;
                                    alu_operation=4'b0000;                
                                    alu_out_sel=1'b0;
                                    pc4_sel=1'b0;
                                    extender_mem=2'b00;            
                                    dmem_en=1'b0;              
                                    dmem_wr=1'b0;              
                                    alu_dmem_sel=1'b0;         
                                    wen_reg_file=1'b0;         
                                    rd_reg_out=5'b00000;
                                    extend_wb=3'd0;
                                    inst_complete_wb=1'b1;
                                   end    
                           default: //// 
                                   begin
                                   src_mux_sel_1 =2'd2;       
                                    src_mux_sel_2=2'd3;        
                                    start_mul=1'b0;            
                                    mulh_mul=1'b0;
                                    alu_operation=4'b0000;                
                                    alu_out_sel=1'b0;
                                    pc4_sel=1'b0;
                                    extender_mem=2'b00;            
                                    dmem_en=1'b0;              
                                    dmem_wr=1'b0;              
                                    alu_dmem_sel=1'b0;         
                                    wen_reg_file=1'b0;         
                                    rd_reg_out=5'b00000;
                                    extend_wb=3'd0;
                                    inst_complete_wb=1'b0;
                                   end      
  
                          endcase            
                       
                       
              7'b0110111:  //// LUI        rd <-  imm<< 12         
                      begin
                               src_mux_sel_1 =2'd2;       ///  src mux sel 2 --- > 0 src mux sel 1 ---> (imm>12) 
                               src_mux_sel_2=2'd1;        
                               start_mul=1'b0;            
                               mulh_mul=1'b0;
                               alu_operation=4'b0001;    ///---- 0001 is shift left operation               
                               alu_out_sel=1'b0;
                               pc4_sel=1'b0;
                               extender_mem=2'b00;            
                               dmem_en=1'b0;              
                               dmem_wr=1'b0;              
                               alu_dmem_sel=1'b0;         
                               wen_reg_file=1'b1;         
                               rd_reg_out=rd_reg;
                               extend_wb=3'd0;
                               inst_complete_wb=1'b0;
                              end
                  
                       
                       
               7'b0010111:  ////    AUIPC  rd <- pc + imm<< 12         
                      begin
                               src_mux_sel_1 =2'd1;       ///  
                               src_mux_sel_2=2'd1;        
                               start_mul=1'b0;            
                               mulh_mul=1'b0;
                               alu_operation=4'b0000;    ///--- alu operation               
                               alu_out_sel=1'b0;
                               pc4_sel=1'b0;
                               extender_mem=2'b00;            
                               dmem_en=1'b0;              
                               dmem_wr=1'b0;              
                               alu_dmem_sel=1'b0;         
                               wen_reg_file=1'b1;         
                               rd_reg_out=rd_reg;
                               extend_wb=3'd0;
                               inst_complete_wb=1'b1;
                              end         
                       
                 
                 
              7'b1101111:  ////  JAL   rd <- pc + 4   pc<--- imm  +  pc          
                      begin
                               src_mux_sel_1 =2'd1;       ///  
                               src_mux_sel_2=2'd1;        
                               start_mul=1'b0;            
                               mulh_mul=1'b0;
                               alu_operation=4'b0000;    ///--- alu operation  add              
                               alu_out_sel=1'b0;
                               pc4_sel=1'b1;
                               extender_mem=2'b00;            
                               dmem_en=1'b0;              
                               dmem_wr=1'b0;              
                               alu_dmem_sel=1'b0;         
                               wen_reg_file=1'b1;         
                               rd_reg_out=rd_reg;
                               extend_wb=3'd0;
                               inst_complete_wb=1'b1;
                              end   
                 
                 
                 7'b1110011:
                            begin
                                 case(fun3)
                                          3'b001:   /// csr rw
                                                 begin
                                                 csr_wen=1'b1;
                                                 csr_operation=2'b00; 
                                                 src_mux_sel_1 =2'd3;       ///  
                                                 src_mux_sel_2=2'd3;        
                                                 start_mul=1'b0;            
                                                 mulh_mul=1'b0;
                                                 alu_operation=4'b0000;    ///--- alu operation  add              
                                                 alu_out_sel=1'b0;
                                                 pc4_sel=1'b0;
                                                 extender_mem=2'b00;            
                                                 dmem_en=1'b0;              
                                                 dmem_wr=1'b0;              
                                                 alu_dmem_sel=1'b0;         
                                                 wen_reg_file=1'b1;         
                                                 rd_reg_out=rd_reg;
                                                 extend_wb=3'd0; 
                                                 inst_complete_wb=1'b1;
                                                 end
                            
                                         3'b010:   /// csr rs
                                                 begin
                                                 csr_wen=1'b1;
                                                 csr_operation=2'b01; 
                                                 src_mux_sel_1 =2'd3;       ///  
                                                 src_mux_sel_2=2'd3;        
                                                 start_mul=1'b0;            
                                                 mulh_mul=1'b0;
                                                 alu_operation=4'b0000;    ///--- alu operation  add              
                                                 alu_out_sel=1'b0;
                                                 pc4_sel=1'b0;
                                                 extender_mem=2'b00;            
                                                 dmem_en=1'b0;              
                                                 dmem_wr=1'b0;              
                                                 alu_dmem_sel=1'b0;         
                                                 wen_reg_file=1'b1;         
                                                 rd_reg_out=rd_reg;
                                                 extend_wb=3'd0; 
                                                 inst_complete_wb=1'b1;
                                                 end
                                   
                                        3'b011:
                                               begin
                                                 csr_wen=1'b1;
                                                 csr_operation=2'b10; 
                                                 src_mux_sel_1 =2'd3;       ///  
                                                 src_mux_sel_2=2'd3;        
                                                 start_mul=1'b0;            
                                                 mulh_mul=1'b0;
                                                 alu_operation=4'b0000;    ///--- alu operation  add              
                                                 alu_out_sel=1'b0;
                                                 pc4_sel=1'b0;
                                                 extender_mem=2'b00;            
                                                 dmem_en=1'b0;              
                                                 dmem_wr=1'b0;              
                                                 alu_dmem_sel=1'b0;         
                                                 wen_reg_file=1'b1;         
                                                 rd_reg_out=rd_reg;
                                                 extend_wb=3'd0; 
                                                 inst_complete_wb=1'b1;
                                                 end
                                        
                                        
                                      default:
                                              begin
                                                  csr_wen=1'b0;
                                                 csr_operation=2'b00; 
                                                 src_mux_sel_1 =2'd2;       ///  
                                                 src_mux_sel_2=2'd3;        
                                                 start_mul=1'b0;            
                                                 mulh_mul=1'b0;
                                                 alu_operation=4'b0000;    ///--- alu operation  add              
                                                 alu_out_sel=1'b0;
                                                 pc4_sel=1'b0;
                                                 extender_mem=2'b00;            
                                                 dmem_en=1'b0;              
                                                 dmem_wr=1'b0;              
                                                 alu_dmem_sel=1'b0;         
                                                 wen_reg_file=1'b0;         
                                                 rd_reg_out=5'd0;
                                                 extend_wb=3'd0;
                                                 inst_complete_wb=1'b0;
                                              
                                              end
                                   
                                   
                                   
                               endcase
                        
                        end
                                        
            
            
            
                
                   
                   
          default: begin   
                           csr_wen=1'b0;
                           csr_operation=2'b00;
                           src_mux_sel_1 =2'd2;       ///  
                           src_mux_sel_2=2'd3;        
                           start_mul=1'b0;            
                           mulh_mul=1'b0;
                           alu_operation=4'b0000;    ///             
                           alu_out_sel=1'b0;
                           pc4_sel=1'b0;
                           extender_mem=2'b00;            
                           dmem_en=1'b0;              
                           dmem_wr=1'b0;              
                           alu_dmem_sel=1'b0;         
                           wen_reg_file=1'b0;         
                           rd_reg_out=5'b00000;
                           extend_wb=3'd0;
                           inst_complete_wb=1'b0;
                          end          
                   
                   
                   
                   
                   
                                    
 endcase  //// level 1 

end

                 
                 
                 
                 
                 
                 
endmodule
