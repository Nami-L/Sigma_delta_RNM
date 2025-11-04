//=============================================================================
// [Filename]       TOP sigma delta ADC usando RNM
// [Project]        Probe
// [Author]         Luis Namigtle - namigtle066@gmail.com
// [Language]       systemverilog
// [Created]        Oct 2025
// [Modified]       -
// [Description]    TOP sigma delta ADC usando Digital mixed signal. Vin es la entrada diferencial positiva, Vdac la negativa
// [Notes]          -Se usa Real porque se van a simular o testear con valores decimales, suponiendo que estamos imitando un circuito analogico
// [Status]         Stable
// [Revisions]      -
//=============================================================================

`timescale 1ns / 1ps

module top(
    input logic rst_i,
    input logic clk_i,
    input real Vin_i,
    output logic  [8:0]Com_o
);

real Vdiff_o; // Salida del amplificador diferencial
real Vint_o; // Salida del integrador
logic Vcomparator_o; // Salida del comparador
real Vdac_o; // Salida del DAC

ampli_dife amplificador (
    .clk_i(clk_i),
    .Vin_i(Vin_i),
    .Vdac_i(Vdac_o),
    .Vout_o(Vdiff_o)
);

integrador integrador1 (
    .clk_i(clk_i),
    .Vin_i(Vdiff_o),
    .Vout_o(Vint_o)
);

comparador comparador1 (
    .clk_i(clk_i),
    .Vp_i(Vint_o),
    .Vn_i(0.0), // voltaje de referencia
    .Vout_o(Vcomparator_o)
);

dac dac1 (
    .clk_i(clk_i),
    .din_i(Vcomparator_o),
    .vout_o(Vdac_o) 
);

cicr_generic_r3s3m2 decimador(
    .clk(clk_i),
    .rst(rst_i),
    .x_in(Vcomparator_o),
    .y_out(Com_o)
);

//assign Com_o = Vcomparator_o;

endmodule: top
