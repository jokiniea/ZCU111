`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2026 12:32:54 PM
// Design Name: 
// Module Name: axis_data_splitter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module axis_data_splitter #(
    parameter TDATA_WIDTH = 512,
    parameter HALF_WIDTH  = 256
)(

    input wire                    aclk,
    input wire                    aresetn,
    
    // Slave interface
    input  wire [TDATA_WIDTH-1:0] s_axis_tdata,
    input  wire                   s_axis_tvalid,
    output wire                   s_axis_tready,

    // Master 0 (DAC0)
    output wire [HALF_WIDTH-1:0]  m0_axis_tdata,
    output wire                   m0_axis_tvalid,
    input  wire                   m0_axis_tready,

    // Master 1 (DAC1)
    output wire [HALF_WIDTH-1:0]  m1_axis_tdata,
    output wire                   m1_axis_tvalid,
    input  wire                   m1_axis_tready
);

    // Split data
    assign m0_axis_tdata = s_axis_tdata[HALF_WIDTH-1:0];
    assign m1_axis_tdata = s_axis_tdata[TDATA_WIDTH-1:HALF_WIDTH];

    // Forward valid
    assign m0_axis_tvalid = s_axis_tvalid;
    assign m1_axis_tvalid = s_axis_tvalid;

    // Backpressure (lockstep)
    assign s_axis_tready = m0_axis_tready & m1_axis_tready;

endmodule