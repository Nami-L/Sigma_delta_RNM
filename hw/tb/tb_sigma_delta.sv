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


`timescale 1ns/1ps
`define M_TWO_PI 6.28318530718586476925286766559005768394338798750211641949889

module tb_sigma_delta ( );

logic clk_i;
real Vin_i;
logic [8:0] decimador_o;

integer file_handle;

parameter  real freq = 1e+6 ; //Frecuencia de muestreo
parameter real amplitude = 1.0; // Amplitud de la señal
initial clk_i = 0;
  localparam time CLK_PERIOD = 10ns;
  always #(CLK_PERIOD / 2) clk_i = ~clk_i;

    logic rst_i = 1;
  initial begin
    repeat(5) @(posedge clk_i);
    rst_i = 0;
  end
  
// instanciamos el modulo
top  modulador ( 
  .rst_i(rst_i),
  .clk_i(clk_i),
  .Vin_i(Vin_i),
  .Com_o(decimador_o)
);

   // Señal senoidal
  always @(posedge clk_i) begin
      Vin_i = 1 + amplitude * $sin(`M_TWO_PI * freq * $realtime * 1e-9);
  end

initial begin

    file_handle = $fopen("decimador_data.txt", "w");

    if (file_handle == 0) begin
        $display("ERROR: No se pudo abrir el archivo de salida.");
        $finish;
    end
    
    // Escribir el encabezado del archivo (opcional, pero recomendado)
    //$fdisplay(file_handle, "Tiempo(ns) | Vin(V) | Decimador_out"); 

    // 2. Ejecutar la simulación y escribir datos
    $display("----------------------------------------------------------------------------------------------------------------");
    $display("INICIANDO SIMULACIÓN y escritura de datos...");

    // Monitoreamos y escribimos la salida del decimador cada ciclo de reloj
    forever @(posedge clk_i) begin
        // Usamos $fwrite para ahorrar espacio o $fdisplay para formato en cada línea
        // Formato: %0t (tiempo), %.5f (Vin), %0d (decimador_o)
        $fdisplay(file_handle, "%0t | %.5f| %0d",
                  $time, Vin_i, decimador_o); 
    end


    #300000ns // Tiempo de simulación
    
    // 3. Cerrar el archivo
    $fclose(file_handle);
    $display("DATOS GUARDADOS en 'decimador_data.txt'");

    $display("\nFIN DE LA SIMULACIÓN");
    $finish;
end

initial begin
$monitor("%0t | Reset = %0d| Entrada = %.5f | Amplificador = %.5f | Integrador = %.5f | Comparador = %0d| Decimador = %0d | DAC = %.5f  ",
         $time, rst_i,Vin_i, modulador.Vdiff_o, modulador.Vint_o,modulador.Vcomparator_o ,decimador_o ,modulador.Vdac_o);
//         Vin_i= 0.0;
 #3000ns

//         Vin_i= 1.0;
// #100000ns

      $finish;
end


endmodule

