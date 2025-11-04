//=============================================================================
// [Filename]       DAC usando RNM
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

module dac (
        input logic clk_i,
        input logic din_i,
        output real vout_o
);

real Vref_pos = 2.1;
real Vref_neg = 0.0;

always @(posedge clk_i) begin
vout_o = (din_i == 1.0) ? Vref_pos : Vref_neg;
end

endmodule: dac