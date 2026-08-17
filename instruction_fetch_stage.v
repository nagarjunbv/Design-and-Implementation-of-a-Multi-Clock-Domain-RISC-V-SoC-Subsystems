`timescale 1ns / 1ps



module instruction_fetch_stage(clk,rst,pc_en
                        ,pc_ex,branch_addr_ex,branch_result_ex,opcode_ex,
                         pc_pluse4_if,pc_if,instruction_if,
                         
                         trap_in,mret_in,
                         mepc_in_id,mtvect_in,
                         branch_pred_result
                         
                         );
                         
                         
input clk,rst,pc_en,branch_result_ex;
input [31:0] pc_ex,branch_addr_ex;
input [6:0] opcode_ex;
input trap_in,mret_in;
input [31:0]mepc_in_id,mtvect_in;

output wire [31:0]pc_pluse4_if,pc_if,instruction_if;
output wire  branch_pred_result;



/// instruction memory wirezz
wire we;
wire [31:0] addr,wdata,rdata;
wire hit;
wire pred_valid;
wire [31:0]branch_pred_out;

//// pc reg
reg [31:0]pc_reg;
reg pc_en_d;
reg stage1;
reg stage2;
reg pred_out;



assign we=1'b0;
assign wdata=32'd0;

//assign pred_valid=1'b0;
//assign branch_pred_out=32'd0;
//wire [31:0] address_to_imem ;






 
i_mem instruction_memory(clk,we,addr,wdata,rdata);

//// pc

always@(posedge clk,posedge rst)
begin
   if(rst)
     begin
     pc_reg<=32'd0;   // if rst pc == 0 

     end
 
   else if(!pc_en)  /// active low enable en 0 -- > pc <-- pc+4 or branch addr
                                     //// en 1 --> pc<-- pc  /// stall 
    begin
          
        
      if(trap_in || mret_in)
         begin
          if(!mret_in)
               begin
               pc_reg  <= mtvect_in;
               end
          else
               begin
               pc_reg <= mepc_in_id;
               
               end
          end   
      else
          begin
          
           if(pred_valid)
             begin
             pc_reg<=branch_pred_out; 
             end
             
           else
               begin
                    if(branch_result_ex)
                          begin
                          pc_reg <= branch_addr_ex;
                          
                          end
                    else
                        begin
                            pc_reg<=pc_reg+32'd4;
                        end                
               end
           end 
    end
    
end

always @(posedge clk or posedge rst) begin
    if (rst) 
      begin
        pc_en_d <= pc_en;
    end 
    else 
       begin
        pc_en_d <= pc_en;   
    end
end

always @(posedge clk or posedge rst) begin
    if (rst) begin
        stage1  <= 1'b0;
        stage2  <=1'b0;
        pred_out <= 1'b0;
    end else begin
        stage1  <= pred_valid; 
        stage2  <= stage1;  
        pred_out <= stage2;   
    end
end





assign addr=pc_reg;
assign instruction_if= (pc_en_d)?32'd0:rdata;
assign pc_if=pc_reg;
assign pc_pluse4_if=pc_reg+4;



branch_predictor branch_pred_if(clk,rst,
                             pc_ex,branch_addr_ex,branch_result_ex,opcode_ex,pc_reg,
                             hit,pred_valid,branch_pred_out);


assign branch_pred_result= pred_out;


endmodule
