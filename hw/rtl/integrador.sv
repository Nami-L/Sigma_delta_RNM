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

module integrador(
    input logic clk_i,
    input real Vin_i,
    output real Vout_o
);

// Niveles de saturacion, 
real V_max = 3.0; 
real V_min = -1.0;
real Vout_temp = 0;
initial Vout_o = 0;

always @(posedge clk_i) begin
    Vout_temp = Vout_o + Vin_i;
    
    if (Vout_temp > V_max)
        Vout_o = V_max;
    else if (Vout_temp < V_min)
        Vout_o = V_min;
    else
        Vout_o = Vout_temp;
end

endmodule: integrador