# Reproducibility notes and limitations

This repository is an organized archival copy of a digital-VLSI project, rather than a fresh end-to-end build. The original RTL and MATLAB source files have **not been rewritten**; the names and paths are reorganized for GitHub readability.

## Training and inference

- `matlab/semeion_top.m` trains a 256-input / 16-hidden / 10-output **fully connected** model and performs float/fixed-point evaluation. It uses random weight initialization and shuffling with no archived random seed; exact reported accuracy is therefore not guaranteed on re-running.
- MATLAB scripts refer to absolute local paths (e.g., `F:\lectures_recording\DVlSI\Project\...`) for writing or loading model/demo files. Replace these paths on your own computer before running.
- Some scripts use MATLAB fixed-point functions, including `sfi`, that may require appropriate MATLAB toolboxes.
- Input data is 16×16 binary Semeion images. This is **not** a convolutional network in the provided code.

## RTL

- `rtl/top_module.v` is the RTL top. The project supplies `verification/Datapath_tb.v` and vectors under `verification/test_vectors/`.
- The Verilog testbench uses relative `$fopen` calls; run from a directory containing `image_test_data.txt` and `original_output.txt`, or adjust the paths locally.
- The archived testbench's reported pass/fail was **not rerun** for this package. The MATLAB accuracy screenshot should not be interpreted as hardware classifier accuracy.
- The synthesis netlist refers to cell modules from the unavailable original technology library; full netlist simulation requires the licensed library models.

## ASIC synthesis and physical design

- The SDC sets a nominal 10 ns clock constraint. The archive includes a technology-mapped Verilog netlist, but no full script bundle, standard-cell LEF views or technology setup needed to recreate the entire flow.
- Genus QoR screenshot reports **28,170.882 library area units**, **10,926 leaf instances**, including **2,180 sequential** and **8,746 combinational** instances. These are original screenshots, not new verification results.
- Innovus timing screenshot reports post-route **setup WNS +3.972 ns**, **hold WNS -0.026 ns**, **136 hold-violating paths**, and 4 max-transition violations.
- `geometry_verification.png` shows **two wiring violations**. `connectivity_verification.png` shows zero reported violations.
- `lec_verification_report.png` shows **1,408 equivalent** and **780 non-equivalent** comparison points. This is **not a passing equivalence report**.
- GDS stream-out screenshots and a binary `project.gds` existed in the original archive. The GDS was not added to the default public package because its embedded technology-cell shapes may have restrictions. Keep your original archive as the source of that output, and confirm permission to publish before releasing it.

## Files not published by default

- `fast_vdd1v0_basicCells.lib`, `slow_vdd1v0_basicCells.lib` — third-party technology libraries.
- `project.gds` — technology-dependent layout file retained in the original ZIP and optionally packaged separately for personal review.
- `DVLSI_PROJ_SHUBHAM.rar` — redundant nested archive of unverified origin, with potential duplicate and licensing-sensitive content.
- `work/`, `vsim.wlf`, `.mpf`, transcript and other simulator-generated workspace files.
- Duplicate root-level Verilog source copies in the original archive; the project version under `DVLSI_PROJ_SHUBHAM/verilog/` is treated as the canonical source.

## Attribution

The source ZIP includes a collaborator-labelled project subdirectory. Its name alone does not establish who authored individual source files. Confirm any coauthor contributions and course-sharing permissions before presenting the project as exclusively individual work or making further publication commitments.
