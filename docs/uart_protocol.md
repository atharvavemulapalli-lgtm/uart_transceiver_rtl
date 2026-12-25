# UART Protocol

## 1. Introduction

UART (Universal Asynchronous Receiver/Transmitter) is an asynchronous serial communication protocol used for exchanging data between two devices.

Unlike synchronous protocols such as SPI, UART does not transmit a separate clock signal alongside the data.

Both communicating devices must agree on the baud rate and frame configuration to ensure reliable communication.

## 2. UART Communication

UART uses two primary signals:

- **TX (Transmit):** Sends serial data.
- **RX (Receive):** Receives serial data.

The TX pin of one device connects to the RX pin of the other device.

Communication is generally full-duplex, allowing simultaneous transmission and reception.

## 3. UART Frame Format

This project initially uses the standard 8N1 configuration.

8N1 represents:

- 8 data bits
- No parity bit
- 1 stop bit

A complete UART frame consists of:

| Field | Description | Logic Level |
|---|---|---|
| Idle | Default line state | HIGH |
| Start Bit | Indicates beginning of transmission | LOW |
| Data Bits | 8-bit payload, LSB first | 0 or 1 |
| Stop Bit | Indicates end of frame | HIGH |

Each frame contains 10 bits in total.

## 4. Data Transmission Order

UART transmits data using Least Significant Bit (LSB) first ordering.

For example, consider:

`tx_data = 8'b10100101`

The transmission order is:

`1 → 0 → 1 → 0 → 0 → 1 → 0 → 1`

The complete frame is:

`0 | 1 0 1 0 0 1 0 1 | 1`

Where:
- First bit: Start bit
- Next eight bits: Data
- Last bit: Stop bit

## 5. Baud Rate

Baud rate represents the number of symbols transmitted per second.

For standard UART communication using binary signaling, one symbol represents one bit.

Therefore:

Bit Rate = Baud Rate

The bit period is calculated as:

\[
T_{bit} = \frac{1}{Baud\ Rate}
\]

For a baud rate of 115200 bps:

\[
T_{bit} = \frac{1}{115200}
\]

\[
T_{bit} \approx 8.68\ \mu s
\]

## 6. Baud Rate Generation

The UART transmitter uses a system clock to determine when to transition between successive bits.

The number of system clock cycles per UART bit is:

\[
CLKS\_PER\_BIT =
\frac{CLK\_FREQ}{BAUD\_RATE}
\]

For this project:

- System clock frequency = 50 MHz
- Baud rate = 115200 bps

\[
CLKS\_PER\_BIT =
\frac{50,000,000}{115200}
\]

\[
CLKS\_PER\_BIT \approx 434
\]

Thus, each UART bit occupies approximately 434 system clock cycles.

## 7. Project Configuration

| Parameter | Value |
|---|---|
| Clock Frequency | 50 MHz |
| Baud Rate | 115200 bps |
| Data Width | 8 bits |
| Parity | None |
| Stop Bits | 1 |
| Frame Format | 8N1 |
| Transmission Order | LSB First |

## 8. References

- UART protocol fundamentals
- Verilog HDL design and simulation
- Icarus Verilog and GTKWave documentation