# Parameterized PWM Generator (Verilog)

## 📌 Overview

This project implements a **fully parameterized Pulse Width Modulation (PWM) generator** using Verilog HDL. The design supports runtime control of both **duty cycle** and **period**, enabling flexible adjustment of output waveform characteristics such as frequency and resolution.

The architecture follows a **counter–comparator model**, making it synthesizable, scalable, and suitable for FPGA deployment.

---

## 🧠 PWM Fundamentals

Pulse Width Modulation (PWM) is a technique used to control the **average power delivered to a load** by modulating the width of digital pulses.

* Output toggles between **HIGH (1)** and **LOW (0)**
* The ratio of HIGH time to total period determines effective output

---

## 📊 Key Definitions

* **Duty Cycle (D)** → Fraction of time signal is HIGH
* **Period (T)** → Total duration of one PWM cycle
* **Frequency (f)** → Number of PWM cycles per second

---

## 📐 Mathematical Formulation

### 🔹 PWM Frequency

f(pwm) = f(clk) / (period + 1)

---

### 🔹 Time Period

t(pwm) = 1 / f(pwm)

---

### 🔹 Duty Cycle

duty_cycle (%) = (duty / (period + 1)) × 100

---

### 🔹 Resolution

resolution = 1 / (period + 1)

---

## ⚙️ Architecture

The design is based on a **time-base counter and comparator**.

### Functional Blocks:

* **Counter** → Generates time reference
* **Comparator** → Compares `counter` with `duty`
* **Duty Register** → Defines ON duration
* **Period Register** → Defines cycle length

---

## 🔁 Operational Flow

1. Counter increments on every clock cycle
2. When `counter ≥ period`, it resets to zero
3. Output logic:

   * HIGH when `counter < duty`
   * LOW otherwise
4. Process repeats continuously

---

## 🧩 Core Logic

```verilog
if (counter < duty)
    pwm_out = 1;
else
    pwm_out = 0;
```

---

## 📂 Project Structure

```
├── rtl/
│   └── pwm_generator.v
├── tb/
│   └── pwm_tb.v
├── sim/
│   └── pwm_waveform.png
└── README.md
```

---

## 🔧 Parameters

| Parameter | Description                            |
| --------- | -------------------------------------- |
| WIDTH     | Bit-width of counter, duty, and period |

---

## 📥 Interface Specification

### Inputs

* `clk`   : System clock
* `rst`   : Asynchronous reset
* `duty`  : Defines ON duration
* `period`: Defines total cycle length

### Output

* `pwm_out`: PWM signal

---

## 📊 Design Characteristics

| Feature       | Description               |
| ------------- | ------------------------- |
| Type          | Sequential digital design |
| Architecture  | Counter + Comparator      |
| Scalability   | Fully parameterized       |
| Synthesizable | Yes                       |
| FPGA Ready    | Yes                       |

---

## ⚠️ Design Constraints

* `duty ≤ period` must be ensured
* PWM frequency inversely proportional to period
* Increasing WIDTH increases resolution but reduces frequency

---

## 🧪 Verification Strategy

The design is verified using a behavioral testbench covering:

* Zero duty cycle (always LOW)
* 50% duty cycle
* High duty cycle
* Full duty cycle (always HIGH)
* Variable period operation
* Edge case: `duty > period`

---

## 📈 Example Configuration

| Parameter       | Value   |
| --------------- | ------- |
| Clock Frequency | 100 MHz |
| Period          | 99      |
| Duty            | 25      |

* PWM Frequency ≈ 1 MHz
* Duty Cycle = 25%

---

## 📌 Applications

* LED brightness control
* Motor speed control
* Switching regulators
* Digital-to-Analog conversion (approximation)

---

## 🚀 How to Run (Vivado)

1. Add RTL and testbench files
2. Set testbench as top module
3. Run behavioral simulation
4. Observe waveform

---

## 🧑‍💻 Author

Vasishta sai

---

## 📜 License

Open-source for educational and development purposes.
