//=============================================================================
// [Filename]       Amplificador Diferencfial usando RNM
// [Project]        Probe
// [Author]         Luis Namigtle - namigtle066@gmail.com
// [Language]       systemverilog
// [Created]        Oct 2025
// [Modified]       -
// [Description]    Amplificador diferencial usando Digital mixed signal. Vin es la entrada diferencial positiva, Vdac la negativa
// [Notes]          -Se usa Real porque se van a simular o testear con valores decimales, suponiendo que estamos imitando un circuito analogico
// [Status]         Stable
// [Revisions]      -
//=============================================================================

`timescale 1ns / 1ps

module ampli_dife ( 
    input logic clk_i,
    input real Vin_i,
    input real Vdac_i,
    output real Vout_o
);


always @(posedge clk_i) begin

Vout_o = Vin_i - Vdac_i;

end
endmodule: ampli_dife
