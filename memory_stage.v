`timescale 1ns / 1ps



module memory_stage(clk,
                    alu_out_ex,
                    rs2_cliped_ex,
                    dmem_en_ex,dmem_wr_ex,alu_dmem_sel_ex,
                    mem_stage_out_alu,
                    mem_stage_out_load,
                    alu_dmem_sel_wb
                    );
input clk;  //rst;
input [31:0] alu_out_ex;
input [31:0] rs2_cliped_ex;
input dmem_en_ex;
input dmem_wr_ex;
input alu_dmem_sel_ex;


output wire[31:0]mem_stage_out_alu;
output wire[31:0]mem_stage_out_load;
output wire alu_dmem_sel_wb;
                   
//// all wires decleration

wire [31:0]mem_out_wire;
wire wen_mem_wire;



//// 

assign wen_mem_wire = dmem_en_ex & dmem_wr_ex;

//// all modules                  

dmem dmem_mem(clk,
              wen_mem_wire,
              alu_out_ex,
              rs2_cliped_ex,
              mem_out_wire
              );


///   

assign mem_stage_out_alu  = alu_out_ex;    //  (alu_dmem_sel_ex)? mem_out_wire:;
assign mem_stage_out_load = mem_out_wire;

assign alu_dmem_sel_wb    =  alu_dmem_sel_ex;


                    
endmodule