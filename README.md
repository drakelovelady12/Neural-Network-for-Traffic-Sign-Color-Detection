# Quantized Neural Network ASIC — RGB Color Classifier

A team-developed 3–3–1 feedforward neural network for streaming RGB pixel classification, implemented in Verilog and evaluated through a 45 nm CMOS ASIC design flow. The project progresses from a 16-bit fixed-point baseline to 8-bit and 4-bit implementations, comparing classification agreement, timing, area and power at **200 MHz**.

**Key result:** The 8-bit design reduces post-route cell area by **72.5%** and estimated power by **72.9%**, while retaining **99.91% agreement with the floating-point MATLAB model** on the original test photo.

<img width="1239" height="541" alt="layout-comparison" src="https://github.com/user-attachments/assets/a5e6503b-0634-45ea-b141-508a14b41711" />

## Architecture and training

The network takes three RGB channels, feeds three parallel hidden neurons and combines their outputs in one final neuron. Each neuron computes a weighted sum plus bias and applies a sigmoid lookup table. The final score is compared against 0.5 to produce a binary mask (white = detected sign color).

- MATLAB training: 12 weights, 4 biases, 1,800 epochs of backpropagation.
- Three-stage neuron: multiplication, sum and bias, sigmoid ROM lookup.
- Network latency: 7 clock cycles (35 ns at 200 MHz).
- Streaming throughput: one pixel per clock (200 million pixels/s at continuous valid input).
  
<img width="727" height="507" alt="training-loss" src="https://github.com/user-attachments/assets/8a1985fd-7bbe-4a62-beea-09985e4bcf55" />

<img width="1651" height="730" alt="pipeline" src="https://github.com/user-attachments/assets/de96a8a5-06ea-4d97-ba7e-1ed753cc91a1" />


## Precision optimization

The original 16-bit design was extended to 8-bit and 4-bit variants while retaining the same network topology and pipeline. Inputs, weights, bias scaling, intermediate arithmetic and sigmoid ROMs were adapted to each precision. The baseline RGB normalization was also optimized using an equivalent shift-and-add expression in place of division by 255.

| Parameter | 16-bit | 8-bit | 4-bit |
|---|---:|---:|---:|
| Input / score format | Q2.14 | Q2.6 | Q2.2 |
| Integer threshold for 0.5 | 8192 | 32 | 2 |
| Score resolution | 1/16384 | 1/64 | 1/4 |
| Latency (cycles) | 7 | 7 | 7 |

<img width="1200" height="533" alt="precision-masks" src="https://github.com/user-attachments/assets/63253eb6-b16c-406e-ac55-5d9885f106e4" />

The 8-bit masks remain close to the baseline. The 4-bit variant produces more false detections in the grass because its score is quantized to only five levels between zero and one. At high saturation, even the floating-point model can misclassify background pixels: this is a limitation of the trained classifier, not solely quantization.

## Verification

A Python bit-exact reference model reproduces the fixed-point arithmetic for each precision. Self-checking testbenches validate scores, classes, valid timing, reset behavior and streaming with idle cycles. Deliberate weight perturbation was used to confirm that the testbench detects errors.

| Metric | 16-bit | 8-bit | 4-bit |
|---|---:|---:|---:|
| Pixels tested across five saturation levels | 417,500 | 417,500 | 417,500 |
| RTL mismatches vs bit-exact model | 0 | 0 | 0 |
| Agreement with MATLAB, original photo | 99.95% | 99.91% | 86.75% |
| Agreement with MATLAB, all 16.7M RGB colors (model only) | 99.81% | 99.55% | 93.73% |

Agreement with MATLAB is not independently labeled classification accuracy. Bit-exact verification establishes consistency with the fixed-point reference, not perfect recognition of yellow objects.

## ASIC implementation and physical verification

MATLAB / Python → Verilog RTL → Cadence Genus synthesis → Innovus floorplanning, placement, CTS and routing → Pegasus DRC/LVS → Xcelium gate-level simulation with SDF.

<img width="1239" height="541" alt="layout-comparison" src="https://github.com/user-attachments/assets/25e49f46-7f66-47be-bd39-08bdedff40aa" />

### Engineering fixes

- Replaced divider-based RGB normalization with a hardware-efficient equivalent for the baseline.
- Restricted signal routing to Metal 1–5 to resolve stacked-via DRC violations.
- Added tie cells for constant inputs to resolve an LVS open in the 4-bit design.
- Exported routed netlists and SDF for the team to verify real post-route delays.

<img width="1213" height="541" alt="physical-verification" src="https://github.com/user-attachments/assets/4ca8e55f-0ebc-4618-9861-4c3b28853bf2" />

All three variants reportedly met the 5 ns clock constraint, passed Pegasus DRC (zero errors) and LVS (MATCH), and passed RTL, synthesized-netlist, routed-netlist and SDF timing simulations (83,500 pixels per run).

## Final PPA comparison

| Metric | 16-bit | 8-bit | 4-bit |
|---|---:|---:|---:|
| Synthesized cells | 6,126 | 1,407 | 388 |
| Post-route cell area (µm²) | 15,210 | 4,185 | 1,252 |
| Die area (µm²) | 26,131 | 7,237 | 2,262 |
| Estimated power at 200 MHz (mW) | 0.837 | 0.227 | 0.0725 |
| Estimated energy per pixel (pJ) | 4.18 | 1.14 | 0.36 |
| Post-route setup slack (ns) | +1.114 | +1.696 | +3.122 |
| Post-route hold slack (ns) | +0.001 | +0.015 | +0.021 |
| Estimated maximum clock (MHz) | 257 | 303 | 532 |
| DRC / LVS / post-layout simulation | 0 / MATCH / PASS | 0 / MATCH / PASS | 0 / MATCH / PASS |

Maximum clock estimates are derived from setup slack at the 5 ns target, not verified operation at those higher frequencies. Power and energy are tool estimates, not silicon measurements. Values use the final Project 4 comparison.

**Design decision:** 8-bit is the preferred balance: about 3.6× smaller cell area and 3.7× lower estimated power than 16-bit, with only a 0.04 percentage-point reduction in agreement on the original photo.

## My contributions and teamwork

- Integrated the team's pipelined neurons into the top-level RGB classifier, including fixed-point input conversion, trained constants, thresholding and valid-signal handling.
- Integrated Drake's reduced-precision neurons into the 8-bit and 4-bit networks and verified neuron and network behavior.
- Developed bit-exact Python verification and exercised the precision variants across multiple image saturation levels.
- Took all three variants through physical implementation and verification, resolving routing and tie-cell issues and exporting netlists and SDF for team verification.

## Tools and skills

Verilog · MATLAB · Python · Fixed-point arithmetic · Neural network quantization · Cadence Xcelium · Genus · Innovus · Pegasus · Tcl · SDC · STA · DRC/LVS · Gate-level simulation

## Evidence and scope

Figures and results are drawn from the team's Project 3 and Project 4 presentations. Results have not been independently rerun for this README. This is a portfolio documentation package, not a complete runnable source release. No PDK files, technology libraries, rule decks, GDS databases or license files are included. Publish screenshots and source files only if permitted by the course, team and applicable technology license.
