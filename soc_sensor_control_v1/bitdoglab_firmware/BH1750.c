#include <stdio.h>
#include "pico/stdlib.h"
#include "hardware/i2c.h"

// =============================
// BH1750
// =============================

#define BH1750_ADDR 0x23
#define BH1750_CONT_H_RES_MODE 0x10

#define I2C_PORT i2c0
#define SDA_PIN 0
#define SCL_PIN 1

// =============================
// GPIO para FPGA
// =============================

// Controle simples (RISC-V)
#define FPGA_GPIO_LOGIC 9

// 4 bits brilho
#define FPGA_BIT0 16
#define FPGA_BIT1 17
#define FPGA_BIT2 19
#define FPGA_BIT3 20

#define LUX_MIN 3.0f
#define LUX_MAX 15.0f

// =============================
// BH1750 leitura
// =============================

float bh1750_read_lux() {
    uint8_t cmd = BH1750_CONT_H_RES_MODE;
    uint8_t data[2];

    if (i2c_write_blocking(I2C_PORT, BH1750_ADDR, &cmd, 1, false) < 0)
        return -1.0f;

    sleep_ms(180);

    if (i2c_read_blocking(I2C_PORT, BH1750_ADDR, data, 2, false) < 2)
        return -1.0f;

    uint16_t raw = (data[0] << 8) | data[1];
    return raw / 1.2f;
}

// =============================
// MAIN
// =============================

int main() {

    stdio_init_all();

    // I2C
    i2c_init(I2C_PORT, 100 * 1000);
    gpio_set_function(SDA_PIN, GPIO_FUNC_I2C);
    gpio_set_function(SCL_PIN, GPIO_FUNC_I2C);
    gpio_pull_up(SDA_PIN);
    gpio_pull_up(SCL_PIN);

    // GPIO setup
    int pins[] = {
        FPGA_GPIO_LOGIC,
        FPGA_BIT0, FPGA_BIT1,
        FPGA_BIT2, FPGA_BIT3
    };

    for (int i = 0; i < 5; i++) {
        gpio_init(pins[i]);
        gpio_set_dir(pins[i], GPIO_OUT);
        gpio_put(pins[i], 0);
    }

    sleep_ms(2000);

    printf("PWM 4-bit Brightness Mode\n");

    while (true) {

        float lux = bh1750_read_lux();
        if (lux < 0) continue;

        // Clamp
        if (lux < LUX_MIN) lux = LUX_MIN;
        if (lux > LUX_MAX) lux = LUX_MAX;

        // Normaliza invertido
        float ratio = (LUX_MAX - lux) / (LUX_MAX - LUX_MIN);
        uint8_t brightness = (uint8_t)(ratio * 15.0f);

        printf("Lux: %.2f -> Brightness: %d\n", lux, brightness);

        // Envia 4 bits
        gpio_put(FPGA_BIT0, (brightness >> 0) & 1);
        gpio_put(FPGA_BIT1, (brightness >> 1) & 1);
        gpio_put(FPGA_BIT2, (brightness >> 2) & 1);
        gpio_put(FPGA_BIT3, (brightness >> 3) & 1);

        // Continua enviando sinal lógico para RISC-V
        gpio_put(FPGA_GPIO_LOGIC, brightness > 0 ? 1 : 0);

        sleep_ms(100);
    }

    return 0;
}