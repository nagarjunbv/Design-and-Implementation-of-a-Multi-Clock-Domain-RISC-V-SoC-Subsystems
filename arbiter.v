module arbiter(clk,rst,req_cpu,req_dam,grant,clear_cpu,clear_dma);

input clk,rst,req_cpu,req_dam,clear_cpu,clear_dma;
output reg grant;


always@(posedge clk)
begin
     if(rst)grant <=1'b0;
     else if(clear_cpu || clear_dma ) grant <=1'b0;
     else   grant <= req_dam&(~grant | ~req_cpu);



end

endmodule