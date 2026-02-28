################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/bsp/driver/riscv_nano/exit.c \
../src/bsp/driver/riscv_nano/interrupt.c \
../src/bsp/driver/riscv_nano/iob.c \
../src/bsp/driver/riscv_nano/pic.c \
../src/bsp/driver/riscv_nano/reg_access.c \
../src/bsp/driver/riscv_nano/util.c 

S_UPPER_SRCS += \
../src/bsp/driver/riscv_nano/crt0.S 

OBJS += \
./src/bsp/driver/riscv_nano/crt0.o \
./src/bsp/driver/riscv_nano/exit.o \
./src/bsp/driver/riscv_nano/interrupt.o \
./src/bsp/driver/riscv_nano/iob.o \
./src/bsp/driver/riscv_nano/pic.o \
./src/bsp/driver/riscv_nano/reg_access.o \
./src/bsp/driver/riscv_nano/util.o 

S_UPPER_DEPS += \
./src/bsp/driver/riscv_nano/crt0.d 

C_DEPS += \
./src/bsp/driver/riscv_nano/exit.d \
./src/bsp/driver/riscv_nano/interrupt.d \
./src/bsp/driver/riscv_nano/iob.d \
./src/bsp/driver/riscv_nano/pic.d \
./src/bsp/driver/riscv_nano/reg_access.d \
./src/bsp/driver/riscv_nano/util.d 


# Each subdirectory must supply rules for building sources it contributes
src/bsp/driver/riscv_nano/%.o: ../src/bsp/driver/riscv_nano/%.S src/bsp/driver/riscv_nano/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: GNU RISC-V Cross Assembler'
	riscv-none-embed-gcc -march=rv32i -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -O0 -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wframe-larger-than=2560  -g3 -x assembler-with-cpp -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" -c -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '

src/bsp/driver/riscv_nano/%.o: ../src/bsp/driver/riscv_nano/%.c src/bsp/driver/riscv_nano/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: GNU RISC-V Cross C Compiler'
	riscv-none-embed-gcc -march=rv32i -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -O0 -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wframe-larger-than=2560  -g3 -DLSCC_STDIO_UART_APB -I"C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\soc_riscv_firmware/src" -I"C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\soc_riscv_firmware/src/bsp" -I"C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\soc_riscv_firmware/src/bsp/driver" -I"C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\soc_riscv_firmware/src/bsp/driver/gpio" -I"C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\soc_riscv_firmware/src/bsp/driver/riscv_nano" -I"C:\fpga\soc_sensor_control_v1\soc_sensor_control_v1\soc_riscv_firmware/src/bsp/driver/uart" -std=gnu11 --specs=picolibc.specs -DPICOLIBC_INTEGER_PRINTF_SCANF -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" -c -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


