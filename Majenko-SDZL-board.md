![WiFire](https://raw.githubusercontent.com/wiki/sergev/LiteBSD/majenko-sdzl-board.jpg)

Majenko SDZL is a [Fubarino SD](http://fubarino.org/sd/index.html)
lookalike board equipped with
[Microchip PIC32MZ](http://www.microchip.com/wwwproducts/Devices.aspx?product=PIC32MZ2048ECG100)
microcontroller.

Features:
 * PIC32MZ microcontroller 200 MHz (MIPS architecture, DSP)
 * 46 available i/o pins, 5V tolerant
 * 14 analog inputs, 0V to 3.3V voltage range
 * Micro SD card connector at SPI2
 * On-board oscillator 24 MHz
 * USB 2.0 OTG controller with mini-USB connector
 * One user LED
 * One user button
 * Reset button
 * ICSP port
 * 3.3V operating voltage

Memory:
 * 2 Mbytes of program Flash memory
 * 160 kbytes of additional boot Flash memory
 * 512 kbytes of RAM

A rich set of peripheral functions is available: UART, SPI, I2C, I2S, ADC, timers.
Two internal oscillators available: 8 MHz and 32 kHz.

# Signals

### Connectors
Function    | PIC32 | Signal | Signal   | PIC32 | Function
------------|-------|--------|----------|-------|---------
            |       |  5V    |  Vin     | ???   | AREF
            |       |  GND   |  GND     |       |
            |       |  3V3P  |  3V3     |       |
            | RF4   |   0    |  CLK     | ???   |
            | RF5   |   1    |  28      | RC15  |
            | RF9   |   2    |  A0      | RB15  |
            | RF10  |   3    |  A1      | RB14  |
            | RF11  |   4    |  A2      | RB13  |
            | RF0   |   5    |  A3      | RB12  |
            | RC13  |   6    |  A4      | RB11  |
            | RC14  |   7    |  A5      | RB10  |
            | RD1   |   8    |  A6      | RB9   |
            | RD2   |   9    |  A7      | RB8   |
            | RD3   |   10   |  A8      | RB6   |
            | RD4   |   11   |  A9      | RB7   |
            | RD5   |   12   |  GND     |       |
PROG button | RB5   |   13   |  3V3     |       |
            | RF0   |   14   |  RST     |       | Reset button
            | RF1   |   15   |  A10     | RB0   |
            | RE0   |   16   |  A11     | RB1   |
            | RE1   |   17   |  A12     | RB2   |
            | RE2   |   18   |  A13     | RB3   |
            | RE3   |   19   |  A14     | RB4   |
            | RE4   |   20   |  27-SS   | RG9   | SS2
            | RE5   |   21   |  26-SDO  | RG8   | SDO2
            | RE6   |   22   |  25-SDI  | RG7   | SDI2
LED         | RE7   |   23   |  24-SCK  | RG6   | SCK2
            |       |  GND   |  GND     |       |
