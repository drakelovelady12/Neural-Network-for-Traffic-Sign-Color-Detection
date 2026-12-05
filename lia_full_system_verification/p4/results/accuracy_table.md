## Match with MATLAB, every possible color (16,777,216)

| Bits | Match |
|---|---|
| 16 | 99.81% |
| 8 | 99.35% |
| 4 | 89.56% |

## Test photo at each saturation

- **Same photo**: matches MATLAB run on that same photo (hardware rounding error)
- **vs original**: matches MATLAB on the normal photo (does it still find the sign?)

| Saturation | Version | Same photo | vs original | White pixels |
|---|---|---|---|---|
| 0.0 | MATLAB | 100.00% | 82.20% | 0.0% |
| 0.0 | 16-bit | 100.00% | 82.20% | 0.0% |
| 0.0 | 8-bit | 100.00% | 82.20% | 0.0% |
| 0.0 | 4-bit | 100.00% | 82.20% | 0.0% |
| 0.5 | MATLAB | 100.00% | 96.82% | 14.6% |
| 0.5 | 16-bit | 99.86% | 96.97% | 14.8% |
| 0.5 | 8-bit | 99.69% | 96.59% | 14.4% |
| 0.5 | 4-bit | 93.95% | 90.77% | 8.6% |
| 1.0 | MATLAB | 100.00% | 100.00% | 17.8% |
| 1.0 | 16-bit | 99.95% | 99.95% | 17.8% |
| 1.0 | 8-bit | 99.83% | 99.83% | 17.9% |
| 1.0 | 4-bit | 98.21% | 98.21% | 16.0% |
| 1.5 | MATLAB | 100.00% | 83.42% | 34.4% |
| 1.5 | 16-bit | 99.25% | 82.67% | 35.1% |
| 1.5 | 8-bit | 96.52% | 80.11% | 37.7% |
| 1.5 | 4-bit | 85.68% | 96.95% | 20.1% |
| 2.0 | MATLAB | 100.00% | 71.25% | 46.6% |
| 2.0 | 16-bit | 99.67% | 70.92% | 46.9% |
| 2.0 | 8-bit | 97.14% | 68.40% | 49.4% |
| 2.0 | 4-bit | 81.50% | 89.26% | 28.1% |
