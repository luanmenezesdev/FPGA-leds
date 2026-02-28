#include "hal.h"
#include "utils.h"
#include <stdio.h>
#include "sys_platform.h"
#include "platform_init.h"
#include "gpio.h"
#include "uart.h"

struct gpio_instance gpio_inst;
struct uart_instance debug_uart;

/* ===== Conectar printf à UART ===== */
static int uart_putchar(char c, FILE *file)
{
    uart_putc(&debug_uart, c);
    if (c == '\n')
        uart_putc(&debug_uart, '\r');
    return 0;
}

static int uart_getchar(FILE *file)
{
    return EOF;
}

static int uart_flush(FILE *file)
{
    return 0;
}

static void bsp_init(void)
{
    /* UART para debug */
    uart_init(&debug_uart,
              UART_INST_BASE_ADDR,
              UART_INST_SYS_CLK * 1000000,
              UART_INST_BAUD_RATE,
              UART0_INST_STOP_BITS,
              UART0_INST_DATA_WIDTH);

    iob_init(uart_putchar, uart_getchar, uart_flush);

    /* GPIO */
    gpio_inst.instance_name = GPIO_INST_NAME;

    gpio_init(&gpio_inst,
              GPIO_INST_BASE_ADDR,
              GPIO_INST_LINES_NUM,
              GPIO_INST_GPIO_DIRS);

    gpio_set_direction(&gpio_inst, 0, GPIO_OUTPUT); // LED
    gpio_set_direction(&gpio_inst, 1, GPIO_INPUT);  // BitDog

    gpio_output_write(&gpio_inst, 0, 1); // LED OFF (ativo LOW)
}

int main(void)
{
    uint32_t input_val;
    uint32_t last_val = 2; // valor impossível para forçar primeiro print

    bsp_init();

    printf("\n=== GPIO Bridge iniciado ===\n");

    while (1)
    {
        gpio_input_get(&gpio_inst, 1, &input_val);

        input_val = input_val ? 1 : 0;

        if (input_val != last_val)
        {
            // debounce simples
            delay(20);

            uint32_t confirm_val;
            gpio_input_get(&gpio_inst, 1, &confirm_val);
            confirm_val = confirm_val ? 1 : 0;

            if (confirm_val == input_val)
            {
                last_val = input_val;

                if (input_val)
                {
                    gpio_output_write(&gpio_inst, 0, 0); // LED ON
                    printf("Entrada = 1 -> LED ON\n");
                }
                else
                {
                    gpio_output_write(&gpio_inst, 0, 1); // LED OFF
                    printf("Entrada = 0 -> LED OFF\n");
                }
            }
        }
    }

    return 0;
}
