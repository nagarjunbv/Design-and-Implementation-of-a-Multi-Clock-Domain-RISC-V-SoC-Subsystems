`timescale 1ns / 1ps

module soc_top(
    clk,rst,
    clk_peripheral,
    clk_dot,
    



    trap_in_id,
    mret_in_id,

    gpio_en,
    gpio_write,
    gpio_read,

    int_out_timer,
    int_out_gpio,

    mem_en,
    mem_read_write,
    mem_addr,
    mem_data_out,
    mem_data_in,
    mem_hit
    );


input clk,rst, clk_peripheral ,clk_dot;



input trap_in_id;
input mret_in_id;

output [31:0] gpio_en;
output [31:0] gpio_write;
input  [31:0] gpio_read;

output int_out_timer;
output int_out_gpio;

output        mem_en;
output        mem_read_write;
output [31:0] mem_addr;
input  [31:0] mem_data_out;
output [31:0] mem_data_in;
input         mem_hit;

reg [31:0]clk_config_reg,clk_en_reg ;


wire [31:0] pc_if_id_pipe_debug;
wire [31:0] alu_out_mem_stage_debug;
wire [31:0] wb_data_debug;
wire [4:0]  wb_addr_debug;

wire        addr_valid_m_axi;
wire        read_write_axi;
wire [31:0] addr_m_axi;
wire [31:0] data_out_m_axi;
wire [31:0] data_in_m_axi;


wire [31:0] m1_ar_addr;
wire        m1_ar_valid;
wire        m1_ar_ready;

wire [31:0] m1_aw_addr;
wire        m1_aw_valid;
wire        m1_aw_ready;

wire [31:0] m1_dr_data;
wire        m1_dr_valid;
wire        m1_dr_ready;
wire [1:0]  m1_dr_resp;

wire [31:0] m1_dw_data;
wire        m1_dw_valid;
wire        m1_dw_ready;
wire [3:0]  m1_dw_strb;

wire        m1_b_ready;
wire        m1_b_valid;
wire [1:0]  m1_b_resp;


wire [31:0] m2_ar_addr;
wire        m2_ar_valid;
wire        m2_ar_ready;

wire [31:0] m2_aw_addr;
wire        m2_aw_valid;
wire        m2_aw_ready;

wire [31:0] m2_dr_data;
wire        m2_dr_valid;
wire        m2_dr_ready;

wire [31:0] m2_dw_data;
wire        m2_dw_valid;
wire        m2_dw_ready;

wire        m2_b_ready;
wire        m2_b_valid;
wire [1:0]  m2_b_resp;


wire [31:0] s1_ar_addr;
wire        s1_ar_valid;
wire        s1_ar_ready;

wire [31:0] s1_aw_addr;
wire        s1_aw_valid;
wire        s1_aw_ready;

wire [31:0] s1_dr_data;
wire        s1_dr_valid;
wire        s1_dr_ready;
wire [1:0]  s1_dr_resp_local;

wire [31:0] s1_dw_data;
wire        s1_dw_valid;
wire        s1_dw_ready;

wire        s1_b_ready;
wire        s1_b_valid;
wire [1:0]  s1_b_resp;


wire [31:0] s2_ar_addr;
wire        s2_ar_valid;
wire        s2_ar_ready;

wire [31:0] s2_aw_addr;
wire        s2_aw_valid;
wire        s2_aw_ready;

wire [31:0] s2_dr_data;
wire        s2_dr_valid;
wire        s2_dr_ready;
wire [1:0]  s2_dr_resp_local;

wire [31:0] s2_dw_data;
wire        s2_dw_valid;
wire        s2_dw_ready;

wire        s2_b_ready;
wire        s2_b_valid;
wire [1:0]  s2_b_resp;


wire [31:0] s3_ar_addr;
wire        s3_ar_valid;
wire        s3_ar_ready;

wire [31:0] s3_aw_addr;
wire        s3_aw_valid;
wire        s3_aw_ready;

wire [31:0] s3_dr_data;
wire        s3_dr_valid;
wire        s3_dr_ready;
wire [1:0]  s3_dr_resp_local;

wire [31:0] s3_dw_data;
wire        s3_dw_valid;
wire        s3_dw_ready;

wire        s3_b_ready;
wire        s3_b_valid;
wire [1:0]  s3_b_resp;


wire [31:0] s4_ar_addr;
wire        s4_ar_valid;
wire        s4_ar_ready;

wire [31:0] s4_aw_addr;
wire        s4_aw_valid;
wire        s4_aw_ready;

wire [31:0] s4_dr_data;
wire        s4_dr_valid;
wire        s4_dr_ready;

wire [31:0] s4_dw_data;
wire        s4_dw_valid;
wire        s4_dw_ready;

wire        s4_b_ready;
wire        s4_b_valid;
wire [1:0]  s4_b_resp;


wire [31:0] s5_ar_addr;
wire        s5_ar_valid;
wire        s5_ar_ready;

wire [31:0] s5_aw_addr;
wire        s5_aw_valid;
wire        s5_aw_ready;

wire [31:0] s5_dr_data;
wire        s5_dr_valid;
wire        s5_dr_ready;
wire [1:0]  s5_dr_resp_local;

wire [31:0] s5_dw_data;
wire        s5_dw_valid;
wire        s5_dw_ready;

wire        s5_b_ready;
wire        s5_b_valid;
wire [1:0]  s5_b_resp;


wire [31:0] s6_ar_addr;
wire        s6_ar_valid;
wire        s6_ar_ready;

wire [31:0] s6_aw_addr;
wire        s6_aw_valid;
wire        s6_aw_ready;

wire [31:0] s6_dr_data;
wire        s6_dr_valid;
wire        s6_dr_ready;

wire [31:0] s6_dw_data;
wire        s6_dw_valid;
wire        s6_dw_ready;

wire        s6_b_ready;
wire        s6_b_valid;
wire [1:0]  s6_b_resp;


wire [31:0] s7_ar_addr;
wire        s7_ar_valid;
wire        s7_ar_ready;

wire [31:0] s7_aw_addr;
wire        s7_aw_valid;
wire        s7_aw_ready;

wire [31:0] s7_dr_data;
wire        s7_dr_valid;
wire        s7_dr_ready;

wire [31:0] s7_dw_data;
wire        s7_dw_valid;
wire        s7_dw_ready;

wire        s7_b_ready;
wire        s7_b_valid;
wire [1:0]  s7_b_resp;


wire [31:0] s8_ar_addr;
wire        s8_ar_valid;
wire        s8_ar_ready;

wire [31:0] s8_aw_addr;
wire        s8_aw_valid;
wire        s8_aw_ready;

wire [31:0] s8_dr_data;
wire        s8_dr_valid;
wire        s8_dr_ready;
wire        s8_dr_last;

wire [31:0] s8_dw_data;
wire        s8_dw_valid;
wire        s8_dw_ready;

wire        s8_b_ready;
wire        s8_b_valid;
wire [1:0]  s8_b_resp;


wire clk_s1,clk_s2,clk_s3,clk_s5,clk_s8;


assign m1_dr_resp = 2'b00;



processor_top processor_0(
    clk,
    rst,
    trap_in_id,
    mret_in_id,
    pc_if_id_pipe_debug,
    alu_out_mem_stage_debug,
    wb_data_debug,
    wb_addr_debug,
    addr_valid_m_axi,
    read_write_axi,
    addr_m_axi,
    data_out_m_axi,
    data_in_m_axi
);


axi_lite_master master_processor(
    clk,
    rst,

    addr_m_axi,
    addr_valid_m_axi,
    data_out_m_axi,
    read_write_axi,
    data_in_m_axi,

    m1_ar_addr,
    m1_ar_valid,
    m1_ar_ready,

    m1_aw_addr,
    m1_aw_valid,
    m1_aw_ready,

    m1_dr_data,
    m1_dr_valid,
    m1_dr_ready,
    m1_dr_resp,

    m1_dw_data,
    m1_dw_valid,
    m1_dw_ready,
    m1_dw_strb,

    m1_b_ready,
    m1_b_valid,
    m1_b_resp
);



axi_interconnect_2m_8s interconnect_0(
    clk,
    rst,

    m1_ar_addr,
    m1_ar_valid,
    m1_ar_ready,

    m1_aw_addr,
    m1_aw_valid,
    m1_aw_ready,

    m1_dr_data,
    m1_dr_valid,
    m1_dr_ready,

    m1_dw_data,
    m1_dw_valid,
    m1_dw_ready,

    m1_b_ready,
    m1_b_valid,
    m1_b_resp,


    m2_ar_addr,
    m2_ar_valid,
    m2_ar_ready,

    m2_aw_addr,
    m2_aw_valid,
    m2_aw_ready,

    m2_dr_data,
    m2_dr_valid,
    m2_dr_ready,

    m2_dw_data,
    m2_dw_valid,
    m2_dw_ready,

    m2_b_ready,
    m2_b_valid,
    m2_b_resp,


    s1_ar_addr,
    s1_ar_valid,
    s1_ar_ready,

    s1_aw_addr,
    s1_aw_valid,
    s1_aw_ready,

    s1_dr_data,
    s1_dr_valid,
    s1_dr_ready,

    s1_dw_data,
    s1_dw_valid,
    s1_dw_ready,

    s1_b_ready,
    s1_b_valid,
    s1_b_resp,


    s2_ar_addr,
    s2_ar_valid,
    s2_ar_ready,

    s2_aw_addr,
    s2_aw_valid,
    s2_aw_ready,

    s2_dr_data,
    s2_dr_valid,
    s2_dr_ready,

    s2_dw_data,
    s2_dw_valid,
    s2_dw_ready,

    s2_b_ready,
    s2_b_valid,
    s2_b_resp,


    s3_ar_addr,
    s3_ar_valid,
    s3_ar_ready,

    s3_aw_addr,
    s3_aw_valid,
    s3_aw_ready,

    s3_dr_data,
    s3_dr_valid,
    s3_dr_ready,

    s3_dw_data,
    s3_dw_valid,
    s3_dw_ready,

    s3_b_ready,
    s3_b_valid,
    s3_b_resp,


    s4_ar_addr,
    s4_ar_valid,
    s4_ar_ready,

    s4_aw_addr,
    s4_aw_valid,
    s4_aw_ready,

    s4_dr_data,
    s4_dr_valid,
    s4_dr_ready,

    s4_dw_data,
    s4_dw_valid,
    s4_dw_ready,

    s4_b_ready,
    s4_b_valid,
    s4_b_resp,


    s5_ar_addr,
    s5_ar_valid,
    s5_ar_ready,

    s5_aw_addr,
    s5_aw_valid,
    s5_aw_ready,

    s5_dr_data,
    s5_dr_valid,
    s5_dr_ready,

    s5_dw_data,
    s5_dw_valid,
    s5_dw_ready,

    s5_b_ready,
    s5_b_valid,
    s5_b_resp,


    s6_ar_addr,
    s6_ar_valid,
    s6_ar_ready,

    s6_aw_addr,
    s6_aw_valid,
    s6_aw_ready,

    s6_dr_data,
    s6_dr_valid,
    s6_dr_ready,

    s6_dw_data,
    s6_dw_valid,
    s6_dw_ready,

    s6_b_ready,
    s6_b_valid,
    s6_b_resp,


    s7_ar_addr,
    s7_ar_valid,
    s7_ar_ready,

    s7_aw_addr,
    s7_aw_valid,
    s7_aw_ready,

    s7_dr_data,
    s7_dr_valid,
    s7_dr_ready,

    s7_dw_data,
    s7_dw_valid,
    s7_dw_ready,

    s7_b_ready,
    s7_b_valid,
    s7_b_resp,


    s8_ar_addr,
    s8_ar_valid,
    s8_ar_ready,

    s8_aw_addr,
    s8_aw_valid,
    s8_aw_ready,

    s8_dr_data,
    s8_dr_valid,
    s8_dr_ready,

    s8_dw_data,
    s8_dw_valid,
    s8_dw_ready,

    s8_b_ready,
    s8_b_valid,
    s8_b_resp
);



axi_lite_timer timer_0(
    clk,
    rst,
    clk_s1,
    rst,
    int_out_timer,

    s1_ar_addr,
    s1_ar_valid,
    s1_ar_ready,

    s1_aw_addr,
    s1_aw_valid,
    s1_aw_ready,

    s1_dr_data,
    s1_dr_valid,
    s1_dr_ready,
    s1_dr_resp_local,

    s1_dw_data,
    s1_dw_valid,
    s1_dw_ready,
    4'b1111,

    s1_b_ready,
    s1_b_valid,
    s1_b_resp
);



axi_lite_gpio gpio_0(
    clk,
    rst,
    clk_s2,
    rst,

    int_out_gpio,
    gpio_en,
    gpio_write,
    gpio_read,

    s2_ar_addr,
    s2_ar_valid,
    s2_ar_ready,

    s2_aw_addr,
    s2_aw_valid,
    s2_aw_ready,

    s2_dr_data,
    s2_dr_valid,
    s2_dr_ready,
    s2_dr_resp_local,

    s2_dw_data,
    s2_dw_valid,
    s2_dw_ready,
    4'b1111,

    s2_b_ready,
    s2_b_valid,
    s2_b_resp
);



axi_lite_dma_config dma_config_0(
    clk,
    rst,

    clk_s3,
    rst,

    s3_ar_addr,
    s3_ar_valid,
    s3_ar_ready,

    s3_aw_addr,
    s3_aw_valid,
    s3_aw_ready,

    s3_dr_data,
    s3_dr_valid,
    s3_dr_ready,
    s3_dr_resp_local,

    s3_dw_data,
    s3_dw_valid,
    s3_dw_ready,
    4'b1111,

    s3_b_ready,
    s3_b_valid,
    s3_b_resp,

    m2_ar_addr,
    m2_ar_valid,
    m2_ar_ready,

    m2_aw_addr,
    m2_aw_valid,
    m2_aw_ready,

    m2_dr_data,
    m2_dr_valid,
    m2_dr_ready,

    m2_dw_data,
    m2_dw_valid,
    m2_dw_ready,

    m2_b_ready,
    m2_b_valid,
    m2_b_resp
);



axi_lite_dot dot_0(
    clk,
    rst,

    clk_s5,
    rst,

    s5_ar_addr,
    s5_ar_valid,
    s5_ar_ready,

    s5_aw_addr,
    s5_aw_valid,
    s5_aw_ready,

    s5_dr_data,
    s5_dr_valid,
    s5_dr_ready,
    s5_dr_resp_local,

    s5_dw_data,
    s5_dw_valid,
    s5_dw_ready,
    4'b1111,

    s5_b_ready,
    s5_b_valid,
    s5_b_resp
);



mem_axi_slave memory_axi_0(
    clk_s8,
    rst,

    mem_en,
    mem_read_write,
    mem_addr,
    mem_data_out,
    mem_data_in,
    mem_hit,

    s8_ar_addr,
    s8_ar_valid,
    s8_ar_ready,
    8'd0,
    3'b010,
    2'b01,

    s8_aw_addr,
    s8_aw_valid,
    s8_aw_ready,
    8'd0,
    3'b010,
    2'b01,

    s8_dr_data,
    s8_dr_valid,
    s8_dr_ready,
    s8_dr_last,

    s8_dw_data,
    s8_dw_valid,
    s8_dw_ready,
    4'b1111,
    1'b1,

    s8_b_ready,
    s8_b_valid,
    s8_b_resp
);



assign s4_ar_ready = 1'b0;
assign s4_aw_ready = 1'b0;
assign s4_dr_data  = 32'd0;
assign s4_dr_valid = 1'b0;
assign s4_dw_ready = 1'b0;
assign s4_b_valid  = 1'b0;
assign s4_b_resp   = 2'b00;


assign s6_ar_ready = 1'b0;
assign s6_aw_ready = 1'b0;
assign s6_dr_data  = 32'd0;
assign s6_dr_valid = 1'b0;
assign s6_dw_ready = 1'b0;
assign s6_b_valid  = 1'b0;
assign s6_b_resp   = 2'b00;


assign s7_ar_ready = 1'b0;
assign s7_aw_ready = 1'b0;
assign s7_dr_data  = 32'd0;
assign s7_dr_valid = 1'b0;
assign s7_dw_ready = 1'b0;
assign s7_b_valid  = 1'b0;
assign s7_b_resp   = 2'b00;



always@(posedge clk)
begin
     if(rst)
     begin
          clk_en_reg <=  32'd0;
          clk_config_reg <= 32'd0;
     end

     else if(addr_valid_m_axi && read_write_axi)
     begin
      case(addr_m_axi)
         32'hf000_fff0: clk_en_reg <=  data_out_m_axi;    ///             dmem|dma|dot|gpio|timer
         32'hf000_fff4: clk_config_reg <=  data_out_m_axi; 
      endcase  
     end

end

/// timer 
clk_gate    timer_clk_gate(
clk_peripheral,
 clk_en_reg[0], clk_s1_gate
);
clk_div_mux timer_clk_div( clk_s1_gate, rst,clk_config_reg[1:0], clk_s1);

//// gpio 
clk_gate gpio_clk_gate(clk_peripheral,clk_en_reg[1],clk_s2_gate);
clk_div_mux gpio_clk_div(clk_s2_gate,rst,clk_config_reg[3:2],clk_s2);

///  dot 
clk_gate dot_clk_gate(clk_dot,clk_en_reg[2],clk_s5_gate);
clk_div_mux dot_clk_div(clk_s5_gate,rst,clk_config_reg[5:4],clk_s5);


/// dam gate
clk_gate dma_clk_gate(clk,clk_en_reg[3],clk_s3);

//// mem gate 
clk_gate memory_clk_gate(clk,clk_en_reg[4],clk_s8);



endmodule