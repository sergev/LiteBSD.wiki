![WiFire](https://digilentinc.com/Data/Products/CHIPKIT-WIFIRE/chipKIT-WiFIRE-obl-600.png)

WF32 board ([schematics](https://digilentinc.com/Data/Products/CHIPKIT-WIFIRE/chipKIT-WiFire_sch.pdf),
[manual](https://digilentinc.com/Data/Products/CHIPKIT-WIFIRE/chipKIT-WiFire_RM_RevB.pdf),
[Eagle files](https://digilentinc.com/Data/Products/CHIPKIT-WIFIRE/chipKIT-WiFire.zip))
is compatible with Arduino platform, but based on
[Microchip PIC32MZ](http://www.microchip.com/wwwproducts/Devices.aspx?product=PIC32MZ2048ECG100)
microcontroller.

Features:
 * PIC32MZ microcontroller 200 MHz (MIPS architecture, DSP)
 * 43 available i/o pins, 5V tolerant
 * 12 analog inputs, 0V to 3.3V voltage range
 * Microchip MRF24WG0MA WiFi module
 * Micro SD card connector
 * On-board oscillator 24 MHz
 * USB 2.0 OTG controller with USB and micro-USB connectors
 * Mini-USB connector with FTDI convertor to UART1
 * Four user LEDs
 * Two user buttons
 * Reset button
 * Potentiometer
 * 3.3V operating voltage
 * Power select switch: from mini-USB, from USB OTG or from external source
 * External power connector, 7V to 15V input voltage recommended, 30V max

Memory:
 * 2 Mbytes of program Flash memory
 * 160 kbytes of additional boot Flash memory
 * 512 kbytes of RAM

A rich set of peripheral functions is available: UART, SPI, I2C, I2S, ADC, timers.
Two internal oscillators available: 8 MHz and 32 kHz.

# Signals
![Pinout](https://raw.githubusercontent.com/wiki/sergev/Tilden/wifire-pinout.png)

### PWM/Digital connector
|| *Function*              || *PIC32* || *Signal*|| *Signal*|| *PIC32* || *Function*              ||
|| VREF-/CVREF0/AERXD2/PMA7|| A9  (28)||    85   ||   AREF  || A10 (29)|| VREF+/CVREF+/AERXD3/PMA6||
|| TRD0                    || G13 (97)||    84   ||   GND   ||  --     || GND                     ||
|| TRD1                    || G12 (96)||    83   ||   13    || A3  (59)|| SDA2, LED               ||
|| TRD2                    || G14 (95)||    82   ||   12    || A2  (58)|| SCL2                    ||
|| TRD3                    || A7  (92)||    81   ||   11    || C4  (9) || T5CK/SDI1               ||
|| TRCLK                   || A6  (91)||    80   ||   10    || D4  (81)|| OC5/PMWR/CN13           ||
|| C2RX/PMD8               || G0  (90)||    79   ||   9     || D3  (78)|| OC4                     ||
|| C2TX/ETXERR/PMD9        || G1  (89)||    78   ||   8     || D12 (79)|| ETXD2/IC5/PMD12         ||
|| ETXCLK/PMD15/CN16       || D7  (84)||    77   ||   7     || E9  (19)|| AERXD1/INT2             ||
|| ETXD3/PMD13/CN19        || D13 (80)||    76   ||   6     || D2  (77)|| OC3                     ||
|| SOSCI/CN1               || C13 (73)||    75   ||   5     || D1  (76)|| OC2                     ||
|| SS1/IC2                 || D9  (69)||    74   ||   4     || C14 (74)|| SOSCO/T1CK/CN0          ||
|| TDO                     || A5  (61)||    73   ||   3     || D0  (72)|| SDO1/OC1/INT0           ||
|| TDI                     || A4  (60)||    72   ||   2     || E8  (18)|| AERXD0/INT1             ||
|| TCK                     || A1  (38)||    71   ||   1     || F8  (53)|| SCL1A/SDO1A/U1ATX       ||
|| TMS                     || A0  (17)||    70   ||   0     || F2  (52)|| SDA1A/SDI1A/U1ARX       ||

### Communication connector
|| *Signal*|| *PIC32* || *Function*                    ||
|| TX3 14  || F13 (39)|| AC1TX/SCK3A/U3BTX/U3ARTS      ||
|| RX3 15  || F12 (40)|| AC1RX/SS3A/U3BRX/U3ACTS       ||
|| TX2 16  || F5  (50)|| SCL3A/SDO3A/U3ATX/PMA8/CN18   ||
|| RX2 17  || F4  (49)|| SDA3A/SDI3A/U3ARX/PMA9/CN17   ||
|| TX1 18  || D15 (48)|| AETXD1/SCK1A/U1BTX/U1ARTS/CN21||
|| RX1 19  || D14 (47)|| AETXD0/SS1A/U1BRX/U1ACTS/CN20 ||
|| SDA 20  || A15 (67)|| AETXEN/SDA1/INT4              ||
|| SCL 21  || A14 (66)|| AETXCLK/SCL1/INT3             ||

### Digital connector
|| *Function*                                             || *PIC32* || *Signal*|| *Signal*|| *PIC32*  || *Function*                                                 ||
|| T3CK/AC2TX                                             || C2  (7) ||  22     ||  23     || C3  (8)  || T4CK/AC2RX                                                 ||
|| VBUS (note useable as I/O)                             ||VBUS (54)||  24     ||  25     || F3  (51) || USBID                                                      ||
|| D-                                                     || G3  (56)||  26     ||  27     || G2  (57) || D+                                                         ||
|| AERXERR                                                || G15 (1) ||  28     ||  29 {3} || G7  (11) || ECRX/SDA2/SDI2A/U2ARX/PMA4/CN9                             ||
|| PMD7                                                   || E7  (5) ||  30     ||  31     || E6  (4)  || PMD6                                                       ||
|| PMD5                                                   || E5  (3) ||  32     ||  33     || E4  (100)|| PMD4                                                       ||
|| PMD3                                                   || E3  (99)||  34     ||  35     || E2  (98) || PMD2                                                       ||
|| PMD1                                                   || E1  (94)||  36     ||  37     || E0  (93) || PMD0                                                       ||
|| SCK1/IC3/PMCS2/PMA15                                   || D10 (70)||  38     ||  39     || D5  (82) || PMRD/CN14                                                  ||
|| EREXERR/AETXERR/PMA12                                  || B11 (35)||  40 {a} ||  41 {b} || B13 (42) || ERXD1/AECOL/PMA10                                          ||
|| ERXD0/AECRS/PMA11                                      || B12 (41)||  42 {c} ||  43 {4} || G8  (12) || ERXDV/AERXDV/ECRSDV/AECRSDV/SCL2A/SDO2A/U2ATX/PMA3/CN10    ||
|| VREF+/CVREF+/AERXD3/PMA6                               || A10 (29)||  44     ||  45     || F0  (87) || C1RX/ETXD1/PMD11                                           ||
|| C1TX/ETXD0/RMD10                                       || F1  (88)||  46     ||  47     || D6  (83) || ETXEN/PMD14/CN15                                           ||
|| RTCC/EMDIO/AEMDIO/IC1                                  || D8  (68)||  48     ||  49     || D11 (71) || EMDC/AEMDC/IC4/PMCS1/PMA14                                 ||
|| ERXDV/AERXDV/ECRSDV/AECRSDV/SCL2A/SDO2A/U2ATX/PMA3/CN10|| G8  (12)||  50 {1} ||  51 {5} || G7  (11) || ECRX/SDA2/SDI2A/U2ARX/PMA4/CN9                             ||
|| ECOL/SCK2A/U2BTX/U2ARTS/PMA5/CN8                       || G6  (10)||  52 {2} ||  53 {6} || G9  (14) || ERXCLK/AERXCLK/EREFCLK/AEREFCLK/SS2A/U2BRX/U2ACTS/PMA2/CN11||

Notes:
 * {1} Also JP3, JP4
 * {2} Also J13-03
 * {3} Also JP3, JP4
 * {4} Also JP3, JP4
 * {5} Also JP3, JP4
 * {6} Also J13-05
 * {a} Also A11
 * {b} Also A13
 * {c} Also A12


### Analog connector
|| *Signal*|| *PIC32* || *Function*                        ||
||  A0     || B0  (25)||  PGED1/CN2                        ||
||  A1     || B1  (24)||  PGEC1/CN3                        ||
||  A2     || B2  (23)||  C2IN-/CN4                        ||
||  A3     || B3  (22)||  C2IN+/CN5                        ||
||  A4     || B4  (21)||  C1IN-/CN6                        ||
||  A5     || B5  (20)||  C1IN+/VBUSON/CN7                 ||
||  A6     || B6  (26)||  PGEC2/OCFA                       ||
||  A7     || B7  (27)||  PGED2/                           ||
||  A8     || B8  (32)||  C1OUT                            ||
||  A9     || B9  (33)||  C2OUT                            ||
||  A10    || B10 (34)||  CVREFOUT/PMA13                   ||
||  A11 {7}|| B11 (35)||  EREXERR/AETXERR/PMA12            ||
||  A12 {8}|| B12 (41)||  ERXD0/AECRS/PMA11                ||
||  A13 {9}|| B13 (42)||  ERXD1/AECOL/PMA10                ||
||  A14    || B14 (43)||  ERXD2/AETXD3/PMALH/PMA1          ||
||  A15    || B15 (44)||  ERXD3/AETXD2/OCFB/PMALL/PMA0/CN12||

Notes:
 * {7} Also 40
 * {8} Also 42
 * {9} Also 41

### Power connector
|| *Signal*|| *PIC32*|| *Function*              ||
||  RST    ||  (13)  ||  MCLR                   ||
||  3V3    ||        ||  VCC +3.3               ||
||  5V0    ||        ||  VCC +5.0               ||
||  GND    ||        ||  GND                    ||
||  GND    ||        ||  GND                    ||
||  VIN    ||        ||  External supply voltage||

# UART and SPI pins
|| *UART*        || *SPI*|| *PIC32*       || *Connector*             ||
||  U1RX (U1ARX) || SDI3 || F2 (52)       || 0 - PWM/Digital, USB    ||
||  U1TX (U1ATX) || SDO3 || F8 (53)       || 1 - PWM/Digital, USB    ||
||  U3RX (U2ARX) || SDI2 || G7 (11)       || 29 - Digital, JP3-JP4   ||
||  U3TX (U2ATX) || SDO2 || G8 (12)       || 43 - Digital, JP3-JP4   ||
||  U2RX (U3ARX) || SDI4 || F4 (49)       || RX2 17 - Communication  ||
||  U2TX (U3ATX) || SDO4 || F5 (50)       || TX2 16 - Communication  ||
||  U4RX (U1BRX) || --   || D14 (47)      || RX1 19 - Communication  ||
||  U4TX (U1BTX) || SCK3 || D15 (48)      || TX1 18 - Communication  ||
||  U6RX (U2BRX) || --   || G9 (14)       || 53 - Digital, J13-05    ||
||  U6TX (U2BTX) || SCK2 || G6 (10)       || 52 - Digital, J13-03    ||
||  U5RX (U3BRX) || --   || F12 (40)      || RX3 15 - Communication  ||
||  U5TX (U3BTX) || SCK4 || F13 (39)      || TX3 14 - Communication  ||
||  --           || SCK1 || D10 (70)      || 38 - Digital            ||
||  --           || SDI1 || C4 (9)        || 11 - PWM/Digital        ||
||  --           || SDO1 || D0 (72)       || 3 - PWM/Digital         ||
