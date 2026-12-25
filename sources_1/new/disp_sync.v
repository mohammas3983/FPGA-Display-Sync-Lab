`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/06/2026 12:42:52 PM
// Design Name: 
// Module Name: disp_sync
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


module VGA_Sync(
    input clk,
    input LOCKED,
    output video_on,
    output hsync,
    output vsync,
    output reg  [23:0] RGB
    );
    localparam H_DISPLAY = 640;
    localparam H_FP      = 16;
    localparam H_SYNC    = 96;
    localparam H_BP      = 48;
    localparam H_TOTAL   = 800;

    localparam V_DISPLAY = 480;
    localparam V_FP      = 11;
    localparam V_SYNC    = 2;
    localparam V_BP      = 31;
    localparam V_TOTAL   = 525;
    reg h_count=10'd0;
    reg v_count=10'd0;
    always @(posedge clk) begin
        if (!LOCKED) begin
            h_count <= 10'd0;
            v_count <= 10'd0;
        end else begin
            if (h_count == H_TOTAL - 1) begin
                h_count <= 10'd0;
                if (v_count == V_TOTAL - 1)
                    v_count <= 10'd0;
                else
                    v_count <= v_count + 10'd1;
            end else begin
                h_count <= h_count + 10'd1;
            end
        end
    end
    assign hsync = ~((h_count >= (H_DISPLAY + H_FP)) && (h_count < (H_DISPLAY + H_FP + H_SYNC)));
    assign vsync = ~((v_count >= (V_DISPLAY + V_FP)) && (v_count < (V_DISPLAY + V_FP + V_SYNC)));
    assign video_on = (h_count < H_DISPLAY) && (v_count < V_DISPLAY);
    reg [7:0] r_reg, g_reg, b_reg;
    always @(*) begin
        if (!video_on) begin
            r_reg = 8'h00;
            g_reg = 8'h00;
            b_reg = 8'h00;
            //color bar Display
        end else begin
            if(h_count < 91) 
             begin
                r_reg = 8'hFF; g_reg = 8'hFF; b_reg = 8'h00; 
            end 
            else if (h_count < 182)
             begin
                 r_reg = 8'h00; g_reg = 8'hFF; b_reg = 8'hFF; 
             end 
            else if (h_count < 273) 
            begin 
                 r_reg = 8'h00; g_reg = 8'hFF; b_reg = 8'h00; 
            end 
            else if (h_count < 364) 
            begin 
                 r_reg = 8'hFF; g_reg = 0'h00; b_reg = 8'hFF; 
            end 
            else if (h_count < 455) 
            begin
                 r_reg = 8'hFF; g_reg = 8'h00; b_reg = 8'h00; 
            end 
            else if (h_count < 546) 
            begin
                 r_reg = 8'h00; g_reg = 8'h00; b_reg = 8'hFF; 
            end 
            else                 
                 begin r_reg = 8'h00; g_reg = 8'h00; b_reg = 8'h00; 
            end 
        end
    end
    always @(posedge clk) begin
        if (!LOCKED)
            RGB <= 24'h000000;
        else
            RGB <= {r_reg, g_reg, b_reg};
    end
endmodule
