module timer(clk,rst,addr,addr_valid,read_write,data_in,data_out,int_out_timer);


input clk,rst,addr_valid,read_write;
input [31:0]addr,data_in;

output int_out_timer;
output reg [31:0]data_out;

/// wire



//// regs

reg [31:0]timer_current_value;
reg [31:0]timer_compare_value;
reg [31:0]timer_control_reg;
reg [31:0]timer_status_reg;
//reg [31:0]timer_counter_reg;

//reg complete;
///constants  


//// all assignments
assign int_out_timer = timer_status_reg[0]&timer_control_reg[1];
/// sequential 

///counter 
always@(posedge clk)
begin
     if(rst) timer_current_value <=  32'd0; 
     else if(timer_control_reg[0]==1'b1 && timer_status_reg[0] == 1'b0)timer_current_value <=  timer_current_value + 32'd1;
     

end

/// reg update

always@(posedge clk)
begin
     if(rst)
     begin
   //       timer_current_value  <=32'd0;
          timer_compare_value  <=32'd0;
          timer_control_reg    <=32'd0;
     //     data_out             <=32'd0; 
          
      end
      
      else if(addr_valid == 1'b1)
          begin
              
               case(addr[7:0])
             
                 8'h04: if(read_write) timer_compare_value <= data_in ;                     
                 8'h08:  if(read_write) timer_control_reg  <= data_in ;
                                                                                                                                                           
               endcase
          
          end
      
end



//// read 
always@(*)
begin
data_out = 32'd0;


  if(addr_valid == 1'b1 && read_write == 1'b0)
    begin  
     case(addr[7:0])
                 8'h00: data_out  = timer_current_value;           
                 8'h04: data_out = timer_compare_value;                                               
                 8'h08: data_out = timer_control_reg;                               
                 8'h0c: data_out = timer_status_reg;     
                 default: data_out = 32'd0;                                                                          
               endcase
    end
end

//// compare and interrupt

always@(posedge clk)
begin
     if(rst) timer_status_reg  <=32'd0;
     else    timer_status_reg <= (timer_compare_value == timer_current_value)?32'd1:32'd0;   
    
end    

endmodule