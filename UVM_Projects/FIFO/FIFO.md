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

## `10` — TEST_CASE_OUTPUTS

# TEST_CASE_1: 10 writes and 10 reads 
<img width="1900" height="815" alt="wr_tx_case_1" src="https://github.com/user-attachments/assets/6ff97f45-4205-4815-982e-2492a8ccd1f2" />


# TEST_CASE_2: 10 writes with time delay and 10 reads without time delay
<img width="1888" height="797" alt="Screenshot 2026-12-25 200005" src="https://github.com/user-attachments/assets/6f70b499-6f82-4647-b71f-5aa46fb349f8" />

# TEST_CASE_3: 10 writes without time delay and 10 reads with time delay
<img width="1892" height="801" alt="Screenshot 2026-12-25 200115" src="https://github.com/user-attachments/assets/92db640b-0e68-438c-9577-f9c495d3bc7c" />

# TEST_CASE_4: 10 writes with time delay and 10 reads with time delay
<img width="1898" height="785" alt="image" src="https://github.com/user-attachments/assets/ae209926-e30c-4a91-8c8d-3d49085d9766" />

# TEST_CASE_5: 10 writes and 10 reads are happend parallel
<img width="1896" height="827" alt="image" src="https://github.com/user-attachments/assets/3bfc9d15-1401-43be-ab25-fd940219c400" />

# TEST_CASE_6: 10 writes and 10 reads are happend parallel and also with time delay
<img width="1892" height="813" alt="image" src="https://github.com/user-attachments/assets/476082bc-b42e-45a4-8b28-49f66d985b41" />

# TEST_CASE_7: 10 writes and 11 reads checking UNDERFLOW 
<img width="1892" height="763" alt="image" src="https://github.com/user-attachments/assets/d0938221-6484-4a52-aa8d-eaf49da4680d" />

# TEST_CASE_8: DEPTH+1 writes and 0 reads checking OVERFLOW
<img width="1900" height="798" alt="image" src="https://github.com/user-attachments/assets/2d7781af-6790-4f7a-af1f-b935266e7fd5" />

# TEST_CASE_9: DEPTH+10 writes and 0 reads checking FULL
<img width="1895" height="785" alt="image" src="https://github.com/user-attachments/assets/47735240-a9f0-4337-b909-0ba8f0ae6bb3" />

# TEST_CASE_10: 0 writes and 10 reads checking EMPTY
<img width="1892" height="793" alt="image" src="https://github.com/user-attachments/assets/f7a7e05e-cec1-472d-9780-87bccf9839e4" />

# Final Covergroup
<img width="1892" height="787" alt="image" src="https://github.com/user-attachments/assets/442d6809-4620-4f55-8f3b-60a856258c28" />

# Code coverage
<img width="1908" height="906" alt="image" src="https://github.com/user-attachments/assets/c5fcbaf3-4887-4c3a-b98d-f47b13e95f59" />


# Assertions
<img width="1880" height="277" alt="image" src="https://github.com/user-attachments/assets/544b18d5-6d94-4f08-b130-1807ce2654d5" />
<img width="1793" height="228" alt="image" src="https://github.com/user-attachments/assets/5a199598-6856-4396-9a96-692864e54b6f" />
<img width="1797" height="163" alt="image" src="https://github.com/user-attachments/assets/1a308e99-87a9-446a-8458-51d4905f9377" />
<img width="1787" height="133" alt="image" src="https://github.com/user-attachments/assets/bd661e14-7cc9-4154-9ccd-3de52585651a" />
<img width="1803" height="211" alt="image" src="https://github.com/user-attachments/assets/c726cdf1-12f8-42d3-8f63-d6e3ca8041d8" />




















<div align="center">

### ⚡ VERIFYING DATA INTEGRITY ACROSS CLOCK DOMAINS.

**FIFOCORE | SYSTEMVERILOG | UVM 1.2**

*Developed as part of my ASIC Design & Verification engineering journey.*

</div>
