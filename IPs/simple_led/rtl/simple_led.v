module simple_led (
    input  wire gpio_i,
    output wire led_o
);

assign led_o = ~gpio_i;

endmodule