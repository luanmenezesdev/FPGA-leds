module simple_led (
    input  wire gpio_in,
    output wire led
);

assign led = gpio_in;

endmodule