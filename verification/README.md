# Original Verilog verification

- Testbench: `Datapath_tb.v`
- Top-level DUT: `../rtl/top_module.v`
- Input images: `test_vectors/image_test_data.txt`
- Expected class labels: `test_vectors/original_output.txt`
- Additional annotated testbench: `Datapath_tb_annote.v`

The original testbench uses `$fopen("image_test_data.txt", "r")` and `$fopen("original_output.txt", "r")`. Set your simulator working directory to `verification/test_vectors/` or edit those relative paths for your environment. No automatic re-run was performed during GitHub packaging.
