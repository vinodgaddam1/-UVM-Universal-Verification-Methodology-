<div align="center">

# ⚡ MEMCORE
### MEMORY VERIFICATION ENGINE

**SYSTEMVERILOG × UVM 1.2 × FUNCTIONAL VERIFICATION**

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-HDL-blue?style=flat-square)
![UVM](https://img.shields.io/badge/UVM-1.2-brightgreen?style=flat-square)
![QuestaSim](https://img.shields.io/badge/QuestaSim-10.7c-orange?style=flat-square)
![Verification](https://img.shields.io/badge/Domain-ASIC%20Verification-purple?style=flat-square)

**FROM TRANSACTION GENERATION TO AUTOMATED DATA CHECKING.**

*An independently developed, modular UVM verification environment for memory write-operation validation.*

</div>

---

## `01` — THE PROJECT

### What are we verifying?

MEMCORE is a SystemVerilog-based memory verification framework developed using **Universal Verification Methodology (UVM 1.2)**.

The environment follows a modular, transaction-oriented architecture to generate memory write operations, drive DUT signals, monitor interface activity, and compare observed transactions against expected behavior.

### Design Objectives

- Develop a reusable UVM testbench architecture.
- Generate directed and multiple write transactions.
- Implement monitor-driven transaction collection.
- Perform automated data checking through a scoreboard.
- Understand component communication using UVM TLM.

---

## `02` — VERIFICATION PIPELINE

<div align="center">

```text
       ┌──────────────────────┐
       │      UVM TEST        │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │     UVM ENV          │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │     SEQUENCER        │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │       DRIVER         │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │     MEMORY DUT       │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │      MONITOR         │
       └──────────┬───────────┘
                  │
                  ▼
       ┌──────────────────────┐
       │     SCOREBOARD       │
       │  EXPECTED vs ACTUAL  │
       └──────────────────────┘
```

</div>

---

## `03` — TEST EXECUTION MATRIX

Currently implemented test scenarios:

| Test | Operation | Verification Objective |
|:---|:---|:---|
| `wr_test` | Single Write | Validate individual write operation |
| `n_wr_test` | Multiple Writes | Validate multiple write transactions |

### Verification Strategy

- Transaction generation through UVM sequences.
- Signal-level communication through the virtual interface.
- Transaction observation through the monitor.
- Automated expected-versus-actual comparison using the scoreboard.

---

## `04` — UVM COMPONENT BREAKDOWN

| Component | Responsibility |
|:---|:---|
| `mem_tx` | Defines memory transaction properties |
| `mem_seq` | Generates transaction stimulus |
| `mem_seqr` | Controls sequence execution |
| `mem_drv` | Drives transactions to the DUT |
| `mem_mon` | Observes DUT interface signals |
| `mem_sbd` | Performs data comparison |
| `mem_agent` | Integrates driver, monitor and sequencer |
| `mem_env` | Connects verification components |
| `mem_test` | Configures and executes test scenarios |
| `mem_top` | Simulation top-level integration |

---

## `05` — TECHNOLOGY STACK

| Category | Technology |
|:---|:---|
| Hardware Description | SystemVerilog |
| Verification Methodology | UVM 1.2 |
| Simulator | QuestaSim 10.7c |
| Communication | UVM TLM |
| Interface Configuration | UVM Resource Database |
| Data Validation | Scoreboard-Based Checking |

---

## `06` — REPOSITORY STRUCTURE

```text
⚡ MEMORY_UVM_VERIFICATION/
│
├── 📘 README.md
│
├── 🔹 mem_top.sv
├── 🔹 mem_interface.sv
├── 🔹 mem_tx.sv
│
├── 🔹 mem_seq.sv
├── 🔹 mem_seqr.sv
├── 🔹 mem_drv.sv
├── 🔹 mem_mon.sv
│
├── 🔹 mem_sbd.sv
├── 🔹 mem_agent.sv
├── 🔹 mem_env.sv
├── 🔹 mem_test.sv
├── 🔹 mem_asser.sv
│
└── ⚙️ run.do
```

---

## `07` — ENGINEERING TAKEAWAYS

Through this implementation, the project explores:

- Modular UVM architecture and component hierarchy.
- Sequence and sequencer communication.
- Driver and DUT interaction.
- Monitor-based transaction collection.
- TLM analysis port communication.
- Virtual interface configuration.
- Scoreboard-based functional checking.

---

## `08` — FUTURE DEVELOPMENT

Potential extensions to the current environment:

- Memory read transaction verification.
- Combined read/write scenarios.
- Constrained-random address and data generation.
- Functional coverage implementation.
- Additional corner-case testing.

---

<div align="center">

### ⚡ BUILDING CONFIDENCE AT THE TRANSACTION LEVEL.

**MEMCORE | SYSTEMVERILOG | UVM 1.2**

*Developed as part of my ASIC Design & Verification engineering journey.*

</div>


# OUTPUT
# <img width="1917" height="897" alt="Screenshot 2026-12-20 195713" src="https://github.com/user-attachments/assets/3833da39-8f55-420d-a11a-00580519cc42" />
# <img width="1886" height="752" alt="Screenshot 2026-12-20 183825" src="https://github.com/user-attachments/assets/8d809139-2b8a-4161-bb86-391a7bf202bd" />
 <img width="1758" height="755" alt="Screenshot 2026-12-20 203759" src="https://github.com/user-attachments/assets/10804a54-91b1-419f-be66-f75da6f41701" />
<img width="1225" height="67" alt="Screenshot 2026-12-20 203811" src="https://github.com/user-attachments/assets/da901fbe-9d26-4afa-a783-bb5290259c3e" />

## Assertion

# <img width="1906" height="502" alt="Screenshot 2026-12-21 190123" src="https://github.com/user-attachments/assets/9cdad2b0-17dc-44ae-a4e2-d59a90cfe1bf" />

# <img width="1797" height="288" alt="Screenshot 2026-12-21 190214" src="https://github.com/user-attachments/assets/3eaf21e9-69b7-4cef-9036-781535ad3f8c" />

# <img width="1888" height="318" alt="Screenshot 2026-12-21 190409" src="https://github.com/user-attachments/assets/b6e7578f-20d9-49ac-aedb-c804b496bceb" />

# <img width="1892" height="306" alt="Screenshot 2026-12-21 190444" src="https://github.com/user-attachments/assets/394b491a-e738-496d-880f-c8909fddaf4b" />

