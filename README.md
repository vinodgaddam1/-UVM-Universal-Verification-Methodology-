# 🚀 UVM-Universal-Verification-Methodology

 UVM (Universal Verification Methodology) is a standardized SystemVerilog-based verification methodology used to verify digital designs such as processors, memories, communication protocols, and other RTL designs. UVM provides a reusable, modular, and scalable testbench architecture that helps verification engineers develop testbenches efficiently and systematically.
# 🎯 Why Do We Use UVM?
1. ♻️ Reusability: Reuse verification components across multiple projects.
2. 🧩 Modularity: Divide the testbench into smaller, independent components.
3. 📈 Scalability: Easily extend the testbench for complex designs.
4. 🎲 Randomization: Generate different test scenarios using constrained-random stimulus.
5. 🤖 Automation: Automate stimulus generation, checking, and reporting.
6. 🐞 Debugging: Use built-in reporting mechanisms to identify errors.


# 🤖 UVM Architecture 
# <img width="959" height="1280" alt="WhatsApp Image 2026-11-22 at 6 29 37 PM" src="https://github.com/user-attachments/assets/b1373f4a-0d52-4ac6-92ef-d1b95596853b" />


# 📚 Important UVM Components
| Component | Description |
|---|---|
| 🧪 `uvm_test` | Top-level test that controls the verification scenario. |
| 🏗️ `uvm_env` | Container that holds agents, scoreboards, and other components. |
| 📦 `uvm_agent` | Groups driver, monitor, and sequencer. |
| 🎛️ `uvm_sequencer` | Controls and provides transactions to the driver. |
| 🚗 `uvm_driver` | Converts transactions into DUT pin-level signals. |
| 👀 `uvm_monitor` | Observes DUT signals and collects transactions. |
| 📊 `uvm_scoreboard` | Compares expected and actual results. |
| 🎲 `uvm_sequence` | Generates stimulus transactions. |
| 📝 `uvm_sequence_item` | Represents an individual transaction. |


# ⏳ UVM Phases
UVM provides predefined phases to control testbench execution.

# <img width="1080" height="1336" alt="WhatsApp Image 2026-11-22 at 6 47 02 PM" src="https://github.com/user-attachments/assets/97fe1cb4-9689-4d7b-8b31-08083493ae9b" />

🔨 Build-time phases:
- build_phase
- connect_phase
- end_of_elaboration_phase
- start_of_simulation_phase
▶️ Run-time phase:
- run_phase
📋 Clean-up phases:
- extract_phase
- check_phase
- report_phase
- final_phase

# 🚀 UVM Factory

What is UVM Factory?
The UVM Factory is a mechanism used to create UVM objects and components dynamically.


Instead of creating a class directly using new(), we use:

"type_id::create()"


| Concept | Meaning |
|---|---|
| Factory | Mechanism for controlled, flexible class creation |
| `new()` | Direct creation |
| `uvm_object_utils` | Registers an object class |
| `uvm_component_utils` | Registers a component class |
| `type_id::create()` | Creates through the Factory |
| Override | Replaces a requested type with another registered type |

# 📚 Factory Registration Macros

What is Factory Registration?
Factory registration means informing the UVM Factory that a particular class is available for Factory-based creation.

<img width="1080" height="1080" alt="WhatsApp Image 2026-11-23 at 5 51 44 PM" src="https://github.com/user-attachments/assets/029c81b9-8ee5-40a8-b5e8-46d963f5ee1c" />

UVM provides two types:

1.uvm_object_utils
This macro is used for classes derived from uvm_object.

Examples:
- Sequence item
- Transaction
- Sequence
  
2.uvm_component_utils
This macro is used for classes derived from uvm_component.

Examples:
- Driver
- Monitor
- Agent
- Environment
- Scoreboard
- Test

1.What is type_id?
Whenever you write:

`uvm_object_utils(mem_tx)
UVM provides a Factory proxy type called type_id.We use it to create objects through the Factory.

Example:
class mem_tx extends uvm_sequence_item;

  `uvm_object_utils(mem_tx)

  function new(string name = "mem_tx");
    super.new(name);
  endfunction

endclass


2. What is get_type()?
get_type() returns the Factory proxy for the class.It is useful when registering Factory overrides.


class mem_tx extends uvm_sequence_item;

  `uvm_object_utils(mem_tx)

  function new(string name = "mem_tx");
    super.new(name);
  endfunction

endclass

Now:
mem_tx::get_type()

This returns the Factory wrapper associated with mem_tx.

3. What is get_type_name()?
get_type_name() returns the registered class's type name as a string.

Example:
class mem_tx extends uvm_sequence_item;

  `uvm_object_utils(mem_tx)

  function new(string name = "mem_tx");
    super.new(name);
  endfunction

endclass

Usage:
mem_tx tx;

tx = mem_tx::type_id::create("tx");

$display("TYPE NAME = %s", tx.get_type_name());

Output:
TYPE NAME = mem_tx


# Type Override


This is one of the most important concepts in UVM Factory.

1. What is Type Override?


Type Override means replacing one class with another class throughout Factory-based creation requests for the original class.


| No. | Method | Purpose |
|---|---|---|
| 1 | `type_id::create()` | Creates an object/component through Factory |
| 2 | `get_type()` | Returns the Factory proxy for a class |
| 3 | `get_type_name()` | Returns the class type name |
| 4 | `set_type_override()` | Replaces a class type globally |
| 5 | `set_inst_override()` | Replaces a class at a specific instance |
| 6 | `set_type_override_by_type()` | Sets type override using Factory proxies |
| 7 | `set_inst_override_by_type()` | Sets instance override using Factory proxies |
| 8 | `print()` | Prints Factory configuration |
| 9 | `debug_create_by_type()` | Debugs Factory creation by type |
| 10 | `debug_create_by_name()` | Debugs Factory creation by name |

# 🚀Type Override vs Instance Override:

1.Type Override

1️⃣ Type Override

What is Type Override?
Type Override replaces the original class with another class for all matching Factory creation requests.

 
2.Instance Override

  2️⃣ Instance Override
What is Instance Override?
Instance Override replaces a class only at a particular instance path.

# 🛑 Objections in UVM
In UVM, objections are used to control the execution of simulation phases, mainly the run_phase.

🎯 Why do we need objections?
UVM doesn't automatically know when your testbench has finished generating and processing transactions.

<img width="1080" height="1302" alt="WhatsApp Image 2026-11-24 at 6 14 50 PM" src="https://github.com/user-attachments/assets/6a8125bd-8416-47e1-908f-00462bd891f7" />




🧑‍💻 Syntax
Raise objection:

phase.raise_objection(this);

Drop objection:

phase.drop_objection(this);


| Step | Code | Meaning |
|---|---|---|
| 1 | `raise_objection()` | Prevents the phase from ending |
| 2 | `#100` | Simulation continues for 100 time units |
| 3 | `drop_objection()` | Signals that this component/test is finished |
| 4 | UVM | Ends `run_phase` when objections are no longer outstanding |

# 🔄 Drain Time in UVM
Drain time in UVM is the extra time UVM waits after all objections have been dropped, before ending a phase.

Syntax:

phase.get_objection().set_drain_time(component, drain_time);

Remember:
- raise_objection() → Keeps the phase alive.
- drop_objection() → Releases the objection.
- set_drain_time() → Adds extra waiting time after objections reach zero.


# 🧩 UVM Object (uvm_object)


In UVM, uvm_object is the base class for creating lightweight objects such as transactions, sequence items, and sequences.It provides built-in functionality like copying, comparing, printing, recording, and factory support (when combined with the appropriate macros).


<img width="1080" height="1440" alt="Picsart_26-11-25_01-21-01-643" src="https://github.com/user-attachments/assets/3b36f8a2-1a36-41db-945a-33f04992ad9a" />

1. What is uvm_object?
uvm_object is the parent class from which many UVM objects are derived.


Examples:
- uvm_sequence_item → Derived from uvm_object.
- uvm_sequence → Derived from uvm_object.

| Code | Description |
|---|---|
| `class my_object extends uvm_object;` | Creates a class derived from `uvm_object`. |
| `` `uvm_object_utils(my_object) `` | Registers the class with the UVM factory. |
| `function new(...)` | Constructor used to create the object. |
| `super.new(name);` | Calls the parent class constructor. |


| Method | Purpose |
|---|---|
| `print()` | Displays the object's properties. |
| `copy()` | Copies data from one object to another. |
| `clone()` | Creates a new object and copies data into it. |
| `compare()` | Compares two objects. |
| `pack()` | Converts object fields into a packed representation. |
| `unpack()` | Restores data from a packed representation. |
| `get_name()` | Returns the object's name. |
| `get_type_name()` | Returns the object's type name. |


Remember:
- 🧩 uvm_object = Data and reusable objects.
 
- 🏗️ uvm_component = Testbench structure and behavior.

- 🎲 uvm_sequence_item = Transaction object.

 
- 🔄 uvm_sequence = Generates and sends transactions.


# 🧩 UVM Components
UVM components are the building blocks of a UVM testbench. They extend the uvm_component class.
1. 🏗️ What is a UVM Component?
A component is a class that represents a permanent part of the verification environment.

Examples:
- 🧪 Test
- 🏠 Environment (ENV)
- 🤖 Agent
- 🚗 Driver
- 👀 Monitor
- 🔄 Sequencer
- 📊 Scoreboard
- 📈 Coverage Collector

# ⚙️ Important Features

| Feature | Description |
|---|---|
| 🏗️ Hierarchy | Parent-child relationship |
| ⏱️ Phases | Build, Connect, Run, Report |
| 🏷️ Factory | Component registration |
| 🔌 TLM | Communication between components |
| ⚙️ Configuration | Configuration database |


# 🆚 Component vs Object

| Feature | 🔷 uvm_component | 🟢 uvm_object |
|---|---|---|
| Hierarchy | Yes | No |
| Parent-child | Yes | No |
| Phases | Yes | No |
| Factory | Yes | Yes |
| Constructor | name, parent | name |
| Examples | Driver, Monitor | Sequence, Transaction |


# 📚 UVM Database 
UVM provides two important databases to share information between components.


# 1. 🔵 UVM Configuration Database (uvm_config_db)
Definition: Used to pass configuration information between UVM components.

Syntax:

// SET
uvm_config_db #(int)::set(this, "*", "NUM", 10);

// GET
uvm_config_db #(int)::get(this, "", "NUM", num);

Important Methods:
- set() – Store information.
- get() – Retrieve information.
Applications:
- 🔌 Virtual Interface
- 🔢 Integer values
- ⚙️ Configuration objects
- 🏷️ Agent configuration
- 🔄 Component configuration


# 2. 🟢 UVM Resource Database (uvm_resource_db)
Definition: Used to store and retrieve shared resources using scope and name.

Syntax:
// SET
uvm_resource_db #(int)::set(
  "GLOBAL", "NUM", 10
);

// GET
uvm_resource_db #(int)::read_by_name(
  "GLOBAL", "NUM", num, this
);

Important Methods:
- set() – Store resource.
- read_by_name() – Retrieve resource by name.
- read_by_type() – Retrieve resource by type.
- write_by_name() – Update resource by name.
- write_by_type() – Update resource by type.
- get_by_name() – Retrieve resource handle by name.

⚔️ Difference

| Feature | Config DB | Resource DB |
|---|---|---|
| Purpose | Configuration | Resource sharing |
| Scope | Component hierarchy | Resource scope |
| set() | ✅ | ✅ |
| get() | ✅ | Different read methods |
| Virtual interface | ✅ | ✅ |
| Integer | ✅ | ✅ |
| Configuration object | ✅ | ✅ |

# 🔵 Multi-Agent Access Using UVM Config DB

Definition: Multiple UVM components can access the same configuration value or virtual interface using uvm_config_db.

# <img width="1280" height="1280" alt="WhatsApp Image 2026-11-30 at 11 17 26 PM" src="https://github.com/user-attachments/assets/0733db1a-7efa-48b1-a906-ee6f9942a197" />

# 🟢 Multi-Agent Access Using UVM Resource DB

Definition: Multiple UVM components can access the same resource from the Resource Database using a common scope and resource name.

Note: For reference I'm Implemented a one example check it.


# 🔄 UVM TLM (Transaction-Level Modeling)
TLM (Transaction-Level Modeling) is a communication mechanism used to transfer transactions between UVM components without directly connecting their internal signals.

Example: A monitor sends transaction data to a scoreboard.

2. 🏗️ TLM Architecture

       🧪 SEQUENCE
             |
             v
        SEQUENCER
             |
             v
          DRIVER
             |
             v
           DUT
             |
             v
          MONITOR
             |
          TLM PORT
             |
             v
        SCOREBOARD



3. 🔌 Types of TLM Connections:

   
| TLM Component | Purpose |
|---|---|
| Port | Sends transactions |
| Export | Provides access to implementation |
| Implementation (IMP) | Implements communication method |
| FIFO | Stores transactions |
| Analysis Port | Broadcasts transactions |



4. 📦 Important TLM Ports:

| Port | Function |
|---|---|
| `uvm_blocking_put_port` | Sends data with blocking |
| `uvm_nonblocking_put_port` | Sends data without blocking |
| `uvm_blocking_get_port` | Receives data with blocking |
| `uvm_nonblocking_get_port` | Receives data without blocking |
| `uvm_analysis_port` | Broadcasts transactions |
| `uvm_analysis_export` | Exposes analysis interface |
| `uvm_analysis_imp` | Receives analysis transactions |


5. 📡 TLM Communication Types:

 1. One-to-One
    
          Producer ──────> Consumer  


3. One-to-Many

                     ┌──> Consumer 1
        Producer ────┼──> Consumer 2
                     └──> Consumer 3


4. Many-to-One
   
          Producer 1 ──┐
          Producer 2 ──┼──> Consumer
          Producer 3 ──┘

# 🔄 UVM TLM 1.0 (Transaction-Level Modeling)

1. 📚 What is TLM 1.0?
TLM 1.0 is a communication mechanism in UVM used to transfer transactions between components through ports, exports and implementation (IMP).

It supports communication between components without directly accessing their internal signals.

2. 🏗️ TLM 1.0 Architecture:


       📤 PRODUCER
             |
          TLM PORT
             |
          TLM EXPORT
             |
          TLM IMP
             |
       📥 CONSUMER


   
3. 🔌 Types of TLM 1.0 Interfaces:

| Interface | Purpose |
|---|---|
| Put | Sends transactions |
| Get | Receives transactions |
| Peek | Reads without removing |
| Transport | Combines request and response |


4. 📦 TLM 1.0 Communication Methods:


| Method | Description |
|---|---|
| `put()` | Sends transaction (blocking) |
| `try_put()` | Attempts to send (non-blocking) |
| `can_put()` | Checks whether sending is possible |
| `get()` | Receives transaction (blocking) |
| `try_get()` | Attempts to receive (non-blocking) |
| `can_get()` | Checks whether receiving is possible |
| `peek()` | Reads without removing |
| `try_peek()` | Attempts to peek without blocking |
| `transport()` | Sends request and receives response |


5. ⚙️ TLM 1.0 Port Types:

| Port Type | Purpose |
|---|---|
| `uvm_blocking_put_port` | Blocking send |
| `uvm_nonblocking_put_port` | Non-blocking send |
| `uvm_blocking_get_port` | Blocking receive |
| `uvm_nonblocking_get_port` | Non-blocking receive |
| `uvm_blocking_peek_port` | Blocking peek |
| `uvm_nonblocking_peek_port` | Non-blocking peek |
| `uvm_blocking_transport_port` | Blocking request-response |
| `uvm_nonblocking_transport_port` | Non-blocking request-response |



6. 🔗 Port vs Export vs IMP:

| Port | Export | IMP |
|---|---|---|
| Initiates communication | Passes communication | Implements communication |
| Used by producer | Connects interfaces | Used by consumer |
| Requires connection | Requires connection | Provides implementation |


Note: Reference see the above code's:

Practical examples: do some practice example:

# 🔷 TLM 1.0 Communication in UVM
TLM (Transaction-Level Modeling) is used for communication between UVM components without directly connecting their signals.

<img width="960" height="1280" alt="WhatsApp Image 2026-12-02 at 12 04 48 AM" src="https://github.com/user-attachments/assets/1362878f-f734-48a2-8420-4a53b6e66783" />

TLM 1.0 supports three types of communication:
1️⃣ Unidirectional Communication ➡️
- Communication happens in one direction only.
- One component acts as a Producer.
- Another component acts as a Consumer.
- Data flows from Producer to Consumer.
📌 Example 1: Monitor sends transaction data to Scoreboard.

📌 Example 2: Sequence sends transaction to Driver through a Sequencer.

Diagram:

Producer ➡️ Consumer

Important points:
- One-way communication.
- Producer sends data.
- Consumer receives data.
- Commonly used TLM interfaces: put(), get() and analysis_write().


2️⃣ Bidirectional Communication ↔️
- Communication happens in both directions.
- Both components can send and receive information.
- Each component can act as both Producer and Consumer.
📌 Example 1: Component A sends a request to Component B, and Component B returns a response.

📌 Example 2: Two UVM components exchange transactions in both directions.

Diagram:

Component A ↔️ Component B

Important points:
- Two-way communication.
- Request and response mechanism.
- Both components can communicate with each other.
- Example interface: transport().
3️⃣ Broadcasting Communication 📢
- One Producer sends the same transaction to multiple Consumers.
- All connected Consumers receive the transaction.
- It is a one-to-many communication mechanism.
📌 Example 1: Monitor broadcasts transaction data to Scoreboard and Coverage Collector.

📌 Example 2: Monitor sends observed transactions to multiple subscribers.



                   ➡️ Consumer A
                 /
    Producer  ──── ➡️ Consumer B
                 \
                   ➡️ Consumer C



  Important points:
- One-to-many communication.
- Multiple Consumers receive the same transaction.
- Producer does not need to know the internal implementation of Consumers.
- Commonly implemented using uvm_analysis_port.

📚 Quick Comparison:

| Type | Communication | Example |
|---|---|---|
| ➡️ Unidirectional | One-way | Monitor → Scoreboard |
| ↔️ Bidirectional | Two-way | Request ↔ Response |
| 📢 Broadcasting | One-to-many | Monitor → Scoreboard + Coverage |


# Example -1: put-interface()
# <img width="3464" height="3464" alt="WhatsApp Image 2026-12-03 at 9 34 01 PM" src="https://github.com/user-attachments/assets/eca6092d-f67d-4f3b-bf61-74309a1440f1" />

# Example -2: get-interface()
# <img width="3464" height="3464" alt="Picsart_26-12-06_14-27-04-693" src="https://github.com/user-attachments/assets/ed3513ed-0be1-484f-82a7-6b44de5e7db7" />

# Example -3: analysis-interface()
# <img width="3464" height="3464" alt="Picsart_26-12-06_14-40-46-779" src="https://github.com/user-attachments/assets/30c730d0-3254-421c-85db-0f7b6ba63716" />

# Example -4: tlm-analysis-export()
# <img width="3464" height="3464" alt="Picsart_26-12-14_19-10-59-575" src="https://github.com/user-attachments/assets/e6285442-649b-4858-b5a4-e1ea4535f45c" />

# Example -5: tlm_fifo()
# <img width="3464" height="3464" alt="Picsart_26-12-15_18-16-39-320" src="https://github.com/user-attachments/assets/a6d8b150-47c7-47ea-9ccd-d1064d79d3bd" />

# Example -6: analysis_fifo()
# <img width="3464" height="3464" alt="Picsart_26-12-16_18-28-38-934" src="https://github.com/user-attachments/assets/9bb7e02e-f07f-4467-848c-7b542eec0e5d" />

# Example-7: Complete_TLM_conncetion()
# <img width="3464" height="3464" alt="Picsart_26-12-17_18-32-51-289" src="https://github.com/user-attachments/assets/85cd1196-2365-4297-aee2-2904af414870" />

# 🚀 Command Line Processor (CLP) in UVM
1. 📌 What is CLP?
Command Line Processor (CLP) is a UVM mechanism used to pass arguments from the simulator command line to the UVM testbench during runtime.It allows us to control simulation behavior without modifying the testbench code.UVM provides the uvm_cmdline_processor class for handling command-line arguments.

2. 🎯 Why do we use CLP?
- ✅ Select different UVM tests.
- ✅ Control verbosity levels.
- ✅ Pass custom arguments.
- ✅ Configure simulation behavior.
- ✅ Control transaction counts.
- ✅ Debug UVM testbenches.

A. Test Selection
| Command | Purpose |
|---|---|
| `+UVM_TESTNAME` | Selects which UVM test to execute |

+UVM_TESTNAME=axi_wr_test

B. Verbosity Control

| Command | Purpose |
|---|---|
| `+UVM_VERBOSITY` | Sets global verbosity |
| `+uvm_set_verbosity` | Sets component-specific verbosity |

# Verbosity levels:
| Level | Meaning |
|---|---|
| `UVM_NONE` | No messages |
| `UVM_LOW` | Low-level messages |
| `UVM_MEDIUM` | Medium-level messages |
| `UVM_HIGH` | High-level messages |
| `UVM_FULL` | Full messages |
| `UVM_DEBUG` | Debug-level messages |

+UVM_VERBOSITY=UVM_HIGH
+uvm_set_verbosity=uvm_test_top.env.agent.drv,*,UVM_HIGH,run

C. Reporting Control

| Command | Purpose |
|---|---|
| `+uvm_set_action` | Changes report action |
| `+uvm_set_severity` | Changes report severity |

+uvm_set_action=*,*,UVM_ERROR,UVM_DISPLAY
+uvm_set_severity=*,*,UVM_WARNING,UVM_ERROR

D. Factory Override
| Command | Purpose |
|---|---|
| `+uvm_set_type_override` | Performs type-based factory override |
| `+uvm_set_inst_override` | Performs instance-based factory override |

+uvm_set_type_override=axi_tx,axi_tx_extended
+uvm_set_inst_override=axi_env.agent.drv,axi_drv,axi_drv_debug

E. Configuration Control

| Command | Purpose |
|---|---|
| `+uvm_set_config_int` | Sets integer configuration |
| `+uvm_set_config_string` | Sets string configuration |

+uvm_set_config_int=*,*,NUM_WR,10
+uvm_set_config_string=*,*,MODE,WRITE

F. Simulation Control

| Command | Purpose |
|---|---|
| `+UVM_TIMEOUT` | Sets maximum simulation time |
| `+UVM_MAX_QUIT_COUNT` | Sets maximum report count before quitting |
| `+UVM_OBJECTION_TRACE` | Enables objection debugging |

+UVM_TIMEOUT=100000
+UVM_OBJECTION_TRACE


# 2. 🔧 UVM Command Line Processor Class Methods

Class name:
uvm_cmdline_processor

| Method | Purpose |
|---|---|
| `get_inst()` | Gets CLP singleton instance |
| `get_args()` | Gets all command-line arguments |
| `get_plusargs()` | Gets all plus arguments |
| `get_uvm_args()` | Gets UVM-specific arguments |
| `get_arg_matches()` | Finds matching arguments |
| `get_arg_value()` | Gets the first matching argument's value |
| `get_arg_values()` | Gets all matching argument values |
| `get_tool_name()` | Returns simulator name |
| `get_tool_version()` | Returns simulator version |

