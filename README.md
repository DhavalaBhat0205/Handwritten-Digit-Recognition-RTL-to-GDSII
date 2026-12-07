# Handwritten Digit Recognition — Neural Network ASIC (RTL to GDSII)

**Digital VLSI project | MATLAB · Verilog · Cadence Genus · Cadence Innovus**  
**Project portfolio: Dhavala Bhat**

This project explores a hardware implementation of a handwritten-digit classifier, from neural-network training and fixed-point conversion through Verilog RTL, logic synthesis, place-and-route, and GDSII stream-out. The original project files, test vectors, a technology-mapped netlist, and screenshots of implementation results are organized here for review.

> **Architecture clarification:** Although the project was described as CNN-based, the archived implementation is a **fully connected feed-forward network** with **256 inputs, 16 hidden neurons, and 10 outputs**; no convolution layers appear in the provided RTL or MATLAB scripts. The term **neural-network classifier** is used throughout to describe the actual design.

## Architecture at a glance

```text
Semeion handwritten-digit dataset (16 × 16 binary pixels)
                        |
               256 input features
                        |
          Fully connected hidden layer
                   16 neurons
                Leaky ReLU activation
                        |
          Fully connected output layer
                  10 class scores
                Leaky ReLU activation
                        |
                  Argmax selection
                        |
                Predicted digit (0–9)
```

The MATLAB training script uses **1,100 training** and **493 test** samples, **50 epochs**, and a **16-neuron hidden layer**. The Verilog datapath uses stored signed 8-bit weights, arithmetic blocks implementing shift/add multiplication, a control FSM, and a 32-bit streaming input interface to load a 256-bit image. The MATLAB code converts parameters to signed **8-bit, 6-fractional-bit** fixed-point values.

## Recorded results

These values are transcribed from **screenshots in the supplied archive**, not from newly run experiments.

| Stage | Archived result | Evidence |
|---|---:|---|
| MATLAB training accuracy | 98.818182% | [Accuracy screenshot](results/matlab/accuracy.png) |
| MATLAB floating-point test accuracy | 87.829615% | [Accuracy screenshot](results/matlab/accuracy.png) |
| MATLAB fixed-point test accuracy | 87.423935% | [Accuracy screenshot](results/matlab/accuracy.png) |
| Genus synthesis cell area | 28,170.882 (library area units) | [QoR screenshot](results/synthesis/qor_area_and_cell_count.png) |
| Genus leaf instances | 10,926 | [QoR screenshot](results/synthesis/qor_area_and_cell_count.png) |
| Post-route setup WNS | +3.972 ns | [Timing summary](results/physical_design/post_route_setup_and_hold.png) |
| Post-route hold WNS | -0.026 ns; 136 violating paths | [Timing summary](results/physical_design/post_route_setup_and_hold.png) |
| Geometry verification | 2 wiring violations | [Geometry summary](results/physical_design/geometry_verification.png) |
| Connectivity verification | 0 reported violations | [Connectivity summary](results/physical_design/connectivity_verification.png) |
| Logic equivalence | 1,408 equivalent and 780 non-equivalent compare points | [LEC screenshot](results/formal/lec_verification_report.png) |

**Important:** This is an **archived RTL-to-GDSII implementation exercise, not a fully signoff-clean tapeout**. Hold timing, geometry verification, and logical equivalence contain unresolved issues in the supplied screenshots. The original archive contains a GDS output, but a public copy is withheld pending confirmation of the standard-cell/technology-file redistribution permissions.

## Implementation screenshots

**Neural-network layout:**

![Original architecture illustration showing the input, hidden and output layers](docs/figures/network_architecture_original.png)

**Post-route implementation:**

![Cadence Innovus routed layout](results/physical_design/post_route_layout_1.png)

**Post-route timing:**

![Cadence Innovus setup and hold summary](results/physical_design/post_route_setup_and_hold.png)

**GDS stream-out summary:**

![GDSII stream-out statistics](results/physical_design/gds_stream_out_summary_1.png)

## Repository structure

```text
rtl/                         Original student Verilog RTL blocks
verification/                Original RTL testbench, stimulus and comparison labels
matlab/                      Training, inference and demo MATLAB scripts
data/                        Semeion dataset and original demo data
dataset/                     Data attribution and source information
synthesis/constraints/       Original clock constraint (.sdc)
synthesis/netlist/           Technology-mapped Genus output (requires cell models)
results/matlab/              Original classifier-accuracy screenshot
results/simulation/          Original pre/post synthesis waveform screenshots
results/synthesis/           Area, timing, schematic and power screenshots
results/formal/              Archived LEC report screenshot
results/physical_design/     Innovus placement, routing, checks and GDS export screenshots
docs/                        Technical notes and input/architecture images
```

The top-level Verilog entry point is [`rtl/top_module.v`](rtl/top_module.v), instantiating [`Datapath`](rtl/Datapath.v) and [`Control_path`](rtl/Control_path.v). The original testbench is [`verification/Datapath_tb.v`](verification/Datapath_tb.v).

## How the source was used

1. Train and evaluate the 256–16–10 neural network using [`matlab/semeion_top.m`](matlab/semeion_top.m) and the Semeion data file.
2. Convert weights and biases to signed fixed point in MATLAB; the RTL archive contains parameter values embedded in the datapath source.
3. Simulate the design in a Verilog simulator with the original [`Datapath_tb`](verification/Datapath_tb.v) and its relative-path stimulus and label files. The testbench reads `image_test_data.txt` and `original_output.txt` from the simulator's working directory.
4. Synthesize the design using Cadence Genus and the original [`constraints_top.sdc`](synthesis/constraints/constraints_top.sdc); examine the archived netlist and screenshots.
5. Perform floorplanning/placement/clocking/routing and checks in Cadence Innovus; see archived evidence in [`results/physical_design/`](results/physical_design/).

These are **historical workflow steps**. The archive does **not** contain enough PDK/LEF/tool setup and full automation scripts to reproduce a complete physical-design run from scratch using only this repository. Some MATLAB files also contain an absolute Windows path that must be updated for your machine; see [reproducibility notes](docs/REPRODUCIBILITY_AND_LIMITATIONS.md).

## Tools and techniques

Verilog HDL · MATLAB · Fixed-point inference · Leaky ReLU · FSM/datapath architecture · ModelSim-style simulation · Cadence Genus · Cadence Innovus · static timing analysis · place-and-route · GDSII export

## Data attribution

This project uses the [Semeion Handwritten Digit dataset](https://archive.ics.uci.edu/dataset/178/semeion+handwritten+digit) from the UCI Machine Learning Repository (DOI: [10.24432/C5SC8V](https://doi.org/10.24432/C5SC8V)), made available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The source dataset was not authored by the repository maintainer. See [data attribution](dataset/README.md).

## Notes on rights and reproducibility

The source ZIP included Cadence academic standard-cell characterization libraries and a routed GDS file. The **public-ready package excludes the technology libraries, binary tool databases, and GDS geometry** until redistribution rights are established. All supplied RTL, data, MATLAB code, synthesized netlist, and selected result screenshots are retained without silently claiming missing verification passes.

No overall license is assigned to the design files in this repository. The original contributors' permissions should be confirmed before granting third-party reuse rights.
