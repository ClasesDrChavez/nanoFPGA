// Módulo principal: hace parpadear un LED usando un contador
module blink_led(
    input  wire clk,   // Entrada de reloj (27 MHz en Tang Nano 9K)
    output wire led    // Salida hacia el LED integrado
);

    // Contador de 25 bits.
    // Con 25 bits puedes contar hasta 33,554,431, suficiente para dividir 27 MHz.
    reg [24:0] counter = 0;

    // Estado actual del LED (0 = apagado, 1 = encendido)
    reg led_state = 0;

    // Bloque secuencial: se ejecuta en cada flanco positivo del reloj
    always @(posedge clk) begin
        // Incrementa el contador en cada ciclo de reloj
        counter <= counter + 1;

        // Cuando el contador llega al valor deseado (~25 millones),
        // se reinicia y se invierte el estado del LED.
        // Esto produce un parpadeo visible (~1 Hz).
        if(counter == 25'd25000000) begin
            counter <= 0;            // Reinicia el contador
            led_state <= ~led_state; // Cambia el estado del LED
        end
    end

    // Conecta el estado del LED a la salida física
    assign led = led_state;

endmodule
