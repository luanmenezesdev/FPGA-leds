module led_logic (
    input  wire        clk_i,          // clock do sistema
    input  wire [3:0]  brightness_i,   // 4 bits vindos da BitDog
    output wire        led_o           // LED externo
);

    // Contador 4-bit (0 a 15)
    reg [3:0] pwm_counter = 4'd0;

    always @(posedge clk_i)
    begin
        pwm_counter <= pwm_counter + 1'b1;
    end

    // PWM comparador
    assign led_o = (pwm_counter < brightness_i);

endmodule
