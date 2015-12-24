![Whitecat](https://raw.githubusercontent.com/wiki/sergev/LiteBSD/whitecat-board-early.jpg)

![Whitecat](https://raw.githubusercontent.com/wiki/sergev/LiteBSD/whitecat-board.jpg)

Citilab Whitecat board is a single-layer prototype board based on
[Microchip PIC32MZ](http://www.microchip.com/wwwproducts/Devices.aspx?product=PIC32MZ2048ECG100)
microcontroller.

Features:
 * PIC32MZ microcontroller 200 MHz (MIPS architecture, DSP)
 * 45 available i/o pins, 5V tolerant
 * 24 analog inputs, 0V to 3.3V voltage range
 * Micro SD card connector at SPI2
 * On-board oscillator 24 MHz
 * Four user LEDs
 * ICSP port
 * 3.3V operating voltage
 * Power input from mini-USB connector

Memory:
 * 2 Mbytes of program Flash memory
 * 160 kbytes of additional boot Flash memory
 * 512 kbytes of RAM

A rich set of peripheral functions is available: UART, SPI, I2C, I2S, ADC, timers.
Two internal oscillators available: 8 MHz and 32 kHz.

# Signals

All PIC32 i/o signals are available on header pins.

Pin # | Signal  | Function
------|---------|-----------
   1  | RE5     | ETXEN
   2  | RE6     | ETXD0
   3  | RE7     | ETXD1
   4  | RG6     | SCK2
   5  | RG7     | SDA4, SDI2
   6  | RG8     | SCL4, SDO2
   7  | ---     | Ground
   8  | ---     | +3.3V
   9  | MCLR    |
   10 | RG9     | SS2
   11 | RB5     | LED1
   12 | RB4     | LED2
   13 | RB3     | LED3, CAN1RX
   14 | RB2     | LED4
   15 | RB1     | PGEC1
   16 | RB0     | PGED1
   17 | RB6     | PGEC2, U2TX
   18 | RB7     | PGED2, U2RX
   19 | ---     | +3.3V
   20 | ---     | Ground
   21 | RB8     | CAN2RX
   22 | RB9     | CAN1TX
   23 | RB10    | TMS
   24 | RB11    | TDO
   25 | ---     | Ground
   26 | ---     | +3.3V
   27 | RB12    | TCK
   28 | RB13    | TDI
   29 | RB14    | SCK3, CAN2TX
   30 | RB15    | EMDC
   31 | RC12    | OSCI
   32 | RC15    | OSCO
   33 | VBUS    |
   34 | VUSB3V3 |
   35 | ---     | Ground
   36 | D-      |
   37 | D+      |
   38 | RF3     | USBID
   39 | ---     | +3.3V
   40 | ---     | Ground
   41 | RF4     | SDA5, U1RX
   42 | RF5     | SCL5, U1TX
   43 | RD9     | SDA1
   44 | RD10    | SCL1, SCK4
   45 | RD11    |
   46 | RD0     | INT0
   47 | RC13    | SOSCI, U3RX
   48 | RC14    | SOSCO, U3TX
   49 | RD1     | EMDIO, SCK1
   50 | RD2     | SDA3
   51 | RD3     | SCL3
   52 | RD4     | U4TX
   53 | RD5     | U4RX
   54 | ---     | +3.3V
   55 | ---     | Ground
   56 | RF0     |
   57 | RF1     |
   58 | RE0     | ERXD1
   59 | ---     | Ground
   60 | ---     | +3.3V
   61 | RE1     | ERXD0
   62 | RE2     | ERXDV
   63 | RE3     | EREFCLK
   64 | RE4     | ERXERR


# UART module

Any 3.3V-compliant USB-to-TTL module can be used to connect to UART1 serial port.

UART module | Whitecat serial connector | PIC32
------------|---------------------------|----------
  RXD       | RXD                       | RF5 (42)
  TXD       | TXD                       | RF4 (41)
  GND       | GND                       | ---


# Ethernet module

The [Waveshare LAN8720 module](http://www.wvshare.com/product/LAN8720-ETH-Board.htm)
([schematic](http://www.waveshare.com/w/upload/0/08/LAN8720-ETH-Board-Schematic.pdf))
adds Ethernet functionality to the Whitecat board.

![LAN8720](http://www.waveshare.com/w/thumb.php?f=LAN8720-ETH-Board_l.jpg&width=300)

Connection:

LAN8720 | Name   | Whitecat | PIC32 | Description
--------|--------|----------|-------|-------------
  1, 2  | VCC    | 8, 60    | ---   | +3.3V
  3, 4  | GND    | 7, 59    | ---   | Ground
  5     | MDC    | 30       | RB15  | EMDC
  6     | MDIO   | 49       | RD1   | EMDIO
  7     | CRS    | 62       | RE2   | ERXDV
  8     | RETCLK | 63       | RE3   | EREFCLK
  9     | RX1    | 58       | RE0   | ERXD1
  10    | RX0    | 61       | RE1   | ERXD0
  11    | TX0    | 2        | RE6   | ETXD0
  12    | TX_EN  | 1        | RE5   | ETXEN
  13    | n/c    | ---      | ---   | Not connected
  14    | TX1    | 3        | RE7   | ETXD1

