# RTL Architecture

## 1. Baud Rate Generator

### 1.1 Purpose

The baud-rate generator produces a periodic clock-enable pulse (`baud_tick`) that determines the timing of UART data transmission.

It uses the system clock to generate a pulse at intervals corresponding to one UART bit period.

### 1.2 Design Specifications

| Parameter | Value |
|---|---|
| System Clock Frequency | 50 MHz |
| Baud Rate | 115200 bps |
| Clock Period | 20 ns |
| Bit Period | Approximately 8.68 µs |
| Clock Cycles Per Bit | 434 |
| Counter Width | 9 bits |

### 1.3 Working Principle

The baud-rate generator consists of a counter and terminal-count detection logic.

1. The counter increments on every rising edge of the system clock.
2. When the counter reaches `CLKS_PER_BIT - 1`, it resets to zero.
3. A one-clock-cycle pulse is generated on `baud_tick`.
4. This process repeats continuously.

### 1.4 Counter Width Calculation

The number of clock cycles per UART bit is:

\[
CLKS\_PER\_BIT =
\frac{CLK\_FREQ}{BAUD\_RATE}
\]

For the selected configuration:

\[
CLKS\_PER\_BIT =
\frac{50,000,000}{115,200}
=434
\]

The required counter width is:

\[
WIDTH = \lceil \log_2(434) \rceil = 9
\]

### 1.5 Reset Behaviour

The module uses an asynchronous active-low reset (`rstn`).

When `rstn` is LOW:
- Counter resets to zero.
- `baud_tick` is driven LOW.

### 1.6 Design Considerations

- The design uses the existing system clock.
- `baud_tick` acts as a clock-enable signal rather than a separate generated clock.
- Parameters allow different clock frequencies and baud rates.
- The terminal count is calculated dynamically using `CLKS_PER_BIT - 1`.

### 1.7 Verification Results

The baud-rate generator was verified using a SystemVerilog testbench with Icarus Verilog.

**Simulation Configuration**

| Parameter | Value |
|---|---|
| Clock Frequency | 10 MHz |
| Baud Rate | 1 MHz |
| Clock Period | 100 ns |
| CLKS_PER_BIT | 10 |

**Test Cases**

| Test Case | Expected Behaviour | Result |
|---|---|---|
| Counter operation | Increment on every rising clock edge | PASS |
| Terminal count | Reset counter at 9 | PASS |
| Tick interval | 1000 ns | PASS |
| Pulse width | 100 ns | PASS |
| Asynchronous reset | Counter and output reset immediately | PASS |

**Verification Tools**

- Icarus Verilog — RTL simulation
- SystemVerilog — Testbench development
- GTKWave — Waveform inspection

The simulation confirmed the expected counter behaviour, baud tick periodicity, pulse duration, and asynchronous reset operation.