module dmem (
    input  wire        clk,
    input  wire        we,
    input  wire [31:0] addr,     
    input  wire [31:0] wdata,
    output reg  [31:0] rdata
);

    
    reg [31:0] mem [0:255];
  /////  reg [31:0]read_reg;

    wire [29:0] word_addr;
    assign word_addr = addr[31:2];   

always @(posedge clk) begin

        if (we)
        begin
            mem[word_addr] <= wdata;
        end
        
            rdata <= mem[word_addr];    
 end

////assign rdata  = read_reg;


endmodule



