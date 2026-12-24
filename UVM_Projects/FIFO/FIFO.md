<div align="center">

# ⚡ FIFOCORE
### ASYNCHRONOUS FIFO VERIFICATION ENGINE

**SYSTEMVERILOG × UVM 1.2 × FUNCTIONAL VERIFICATION**

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-HDL-blue?style=flat-square)
![UVM](https://img.shields.io/badge/UVM-1.2-brightgreen?style=flat-square)
![QuestaSim](https://img.shields.io/badge/QuestaSim-10.7c-orange?style=flat-square)
![Verification](https://img.shields.io/badge/Domain-ASIC%20Verification-purple?style=flat-square)

**FROM INDEPENDENT READ/WRITE TRANSACTIONS TO AUTOMATED DATA INTEGRITY CHECKING.**

*An independently developed, modular UVM verification environment for asynchronous FIFO functionality.*

</div>

---

## `01` — THE PROJECT

### What are we verifying?

FIFOCORE is a SystemVerilog-based asynchronous FIFO verification framework developed using **Universal Verification Methodology (UVM 1.2)**.

An asynchronous FIFO enables data transfer between two independent clock domains using separate write and read clocks.

The verification environment follows a modular, transaction-oriented architecture to generate write and read operations, drive DUT signals, monitor interface activity, and compare actual read data against expected data using a scoreboard.

### Design Objectives

- Develop a reusable UVM-based FIFO verification architecture.
- Generate independent write and read transactions.
- Verify asynchronous FIFO operations using separate clock domains.
- Validate data integrity during write and read operations.
- Implement monitor-driven transaction collection.
- Perform automated data checking through a scoreboard.
- Verify FIFO behavior under different write/read timing conditions.

---

## `02` — VERIFICATION PIPELINE

<div align="center">

```text
       ┌──────────────────────┐
       │      UVM TEST        │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │      UVM ENV         │
       └──────────┬───────────┘
                  │
       ┌──────────▼───────────┐
       │    VIRTUAL SEQ       │
       └──────────┬───────────┘
                  │
          ┌───────┴───────┐
          │               │
   ┌──────▼──────┐ ┌──────▼──────┐
   │ WRITE AGENT │ │ READ AGENT  │
   └──────┬──────┘ └──────┬──────┘
          │               │
   ┌──────▼──────┐ ┌──────▼──────┐
   │ WRITE DRIVER│ │ READ DRIVER│
   └──────┬──────┘ └──────┬──────┘
          │               │
          └───────┬───────┘
                  │
          ┌───────▼───────┐
          │  ASYNC FIFO   │
          │      DUT      │
          └───────┬───────┘
                  │
          ┌───────▼───────┐
          │   MONITORS    │
          └───────┬───────┘
                  │
          ┌───────▼───────┐
          │  SCOREBOARD   │
          │ EXPECTED vs   │
          │    ACTUAL     │
          └───────────────┘
```

</div>

---

## `03` — TEST EXECUTION MATRIX

Implemented test scenarios:

| Test | Operation | Verification Objective |
|:---|:---|:---|
| `fifo_wr_rd_test` | Write and Read | Validate FIFO write/read functionality |
| `fifo_wr_rd_virtual` | Virtual Sequence | Coordinate write and read agents |

### Verification Strategy

- Independent write and read transaction generation.
- Separate write and read clock domains.
- Virtual interface-based DUT communication.
- Monitor-driven transaction collection.
- Scoreboard-based expected-versus-actual comparison.
- Verification of data integrity across FIFO operations.
- Configurable write/read delays for transaction timing variation.

---

## `04` — UVM COMPONENT BREAKDOWN

| Component | Responsibility |
|:---|:---|
| `fifo_tx` | Defines FIFO transaction properties |
| `fifo_wr_seq` | Generates write transactions |
| `fifo_rd_seq` | Generates read transactions |
| `fifo_seqr` | Controls sequence execution |
| `fifo_drv` | Drives transactions to the FIFO DUT |
| `fifo_mon` | Observes FIFO interface activity |
| `fifo_sbd` | Checks expected versus actual data |
| `fifo_agent` | Integrates driver, monitor and sequencer |
| `fifo_env` | Integrates verification components |
| `fifo_virtual_seq` | Coordinates write and read sequences |
| `fifo_test` | Configures and executes test scenarios |
| `fifo_top` | Simulation top-level integration |

---

## `05` — TECHNOLOGY STACK

| Category | Technology |
|:---|:---|
| Hardware Description | SystemVerilog |
| Verification Methodology | UVM 1.2 |
| Simulator | QuestaSim 10.7c |
| Communication | UVM TLM |
| Interface Configuration | UVM Resource Database |
| Clock Domains | Independent Write and Read Clocks |
| Data Validation | Scoreboard-Based Checking |
| Stimulus Generation | Directed and Configurable Transactions |

---

## `06` — FIFO ARCHITECTURE

### Asynchronous FIFO Operation

An asynchronous FIFO supports communication between two independent clock domains.

**Write Domain**
- `wr_clk`: Write clock.
- `wr_en`: Enables write operation.
- `wr_data`: Input data.
- `full`: Indicates FIFO cannot accept additional data.

**Read Domain**
- `rd_clk`: Read clock.
- `rd_en`: Enables read operation.
- `rd_data`: Output data.
- `empty`: Indicates FIFO has no available data.

### Important Verification Scenarios

- Write operation validation.
- Read operation validation.
- Write and read with independent clocks.
- FIFO full and empty behavior.
- Data integrity across clock domains.
- Different write/read delays.

---

## `07` — REPOSITORY STRUCTURE

```text
⚡ FIFO_UVM_VERIFICATION/
│
├── 📘 README.md
│
├── 🔹 fifo_top.sv
├── 🔹 fifo_interface.sv
├── 🔹 fifo_tx.sv
│
├── 🔹 fifo_wr_seq.sv
├── 🔹 fifo_rd_seq.sv
├── 🔹 fifo_seqr.sv
├── 🔹 fifo_drv.sv
├── 🔹 fifo_mon.sv
│
├── 🔹 fifo_sbd.sv
├── 🔹 fifo_agent.sv
├── 🔹 fifo_env.sv
├── 🔹 fifo_test.sv
│
└── ⚙️ run.do
```

---

## `08` — ENGINEERING TAKEAWAYS

Through this implementation, the project explores:

- Asynchronous FIFO verification concepts.
- Independent write/read clock domains.
- Modular UVM architecture and component hierarchy.
- Sequence and sequencer communication.
- Driver and DUT interaction.
- Monitor-based transaction collection.
- TLM analysis port communication.
- Virtual interface configuration.
- Scoreboard-based data integrity checking.
- Coordinating concurrent write and read operations.

---

## `09` — FUTURE DEVELOPMENT

Potential extensions to the current environment:

- Constrained-random transaction generation.
- FIFO full and empty boundary testing.
- Functional coverage implementation.
- Assertions for FIFO protocol properties.
- Additional clock frequency ratio testing.
- Reset and recovery scenario verification.
- Extended simultaneous read/write testing.

---

<div align="center">

### ⚡ VERIFYING DATA INTEGRITY ACROSS CLOCK DOMAINS.

**FIFOCORE | SYSTEMVERILOG | UVM 1.2**

*Developed as part of my ASIC Design & Verification engineering journey.*

</div>
