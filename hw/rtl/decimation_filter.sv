//=============================================================================
// [Filename]       Decimador usando RNM
// [Project]        Probe
// [Author]         Luis Namigtle - namigtle066@gmail.com
// [Language]       systemverilog
// [Created]        Oct 2025
// [Modified]       -
// [Description]  
// [Notes]          -Se usa Real porque se van a simular o testear con valores decimales, suponiendo que estamos imitando un circuito analogico
// [Status]         Stable
// [Revisions]      -
//=============================================================================

`timescale 1ns / 1ps

module decimation_filter(

    input logic sdm_out,
    input logic smd_clk,
    input logic f_clk,
    input logic rst,
    output logic [15:0] sdADC_out
);


// Inicializacion de variables

logic [23:0] ac1;
logic [23:0] ac2;
logic [23:0] ac3;
logic [23:0] ac3_r2;
logic [23:0] dif1, dif2, dif3;
logic [23:0] dif1_r1, dif2_r1;

//sinc3 decimation_filter

assign sdADC = (sdm_out==1'b0) ? 24'd0 : 24'd1;

always @(posedge smd_clk or negedge rst) begin

    if (!rst) begin
        ac1 <= 24'd0;
        ac2 <= 24'd0;
        ac3 <= 24'd0;
    end else begin
        ac1 <= ac1 + sdADC;
        ac2 <= ac2 + ac1;
        ac3 <= ac3 + ac2;
    end     
end


//Decimador

always @(posedge f_clk or negedge rst) begin

    if (!rst) begin
        ac3_r2  <= 24'd0;
        dif1_r1 <= 24'd0;
        dif2_r1 <= 24'd0;
        sdADC_out <= 16'd0;
    end else begin

    dif1 = ac3 - ac3_r2;
    dif2 = dif1 - dif1_r1;
    dif3 = dif2 - dif2_r1;
    ac3_r2 = ac3;
    dif1_r1 = dif1;
    dif2_r1 = dif2;
    sdADC_out = dif3[23:8]; // Salida de 16 bits

    end     
end

endmodule: decimation_filter