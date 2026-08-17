module tag_memory_92x64(clk,rst,mem_en,addr,read_write,data_in,data_out,data_valid);
    input              clk;
    input              rst;
    input              mem_en;
    input      [31:0]   addr;      
       
    input              read_write;  // 1 = Write, 0 = Read
    input      [91:0]  data_in;
    output reg [91:0]  data_out;
    output reg data_valid;
  
    reg [91:0] memory [0:63];



    always @(posedge clk) 
    begin
        if (mem_en && read_write)memory[addr] <= data_in;
   
    end
    
    
    always@(posedge clk)
    begin
         if(rst)
         begin 
              data_out   <= 92'd0;
              data_valid <= 1'b0;
         end
         
         else if(mem_en && !read_write)
         begin
              data_out   <= memory[addr];
              data_valid <= 1'b1;
         end
         
        else 
        begin
             data_out <= 92'd0;
             data_valid <=1'b0;
           
        end
         
    end

endmodule
