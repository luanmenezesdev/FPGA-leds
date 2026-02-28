`timescale 1ns/1ps

module led_logic_tb;

    // ===== Sinais =====
    reg        clk_i;
    reg [3:0]  brightness_i;
    wire       led_o;

    // ===== Instancia o DUT =====
    led_logic dut (
        .clk_i(clk_i),
        .brightness_i(brightness_i),
        .led_o(led_o)
    );

    // ===== Geração de clock (100 MHz -> 10ns período) =====
    initial clk_i = 0;
    always #5 clk_i = ~clk_i;

    // ===== Estímulos =====
    initial
    begin
        $dumpfile("led_logic_tb.vcd");
        $dumpvars(0, led_logic_tb);

        // Começa desligado
        brightness_i = 4'd0;
        #200;

        // 25% duty
        brightness_i = 4'd4;
        #200;

        // 50% duty
        brightness_i = 4'd8;
        #200;

        // 75% duty
        brightness_i = 4'd12;
        #200;

        // 100% duty
        brightness_i = 4'd15;
        #200;

        $finish;
    end

endmodule
