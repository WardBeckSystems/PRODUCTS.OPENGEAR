---
type: "product"
code: "D6203"
title: "D6203A stereo A-to-AES converter: pick-and-place programs"
category: "openGear"
year: 2008
tags: ["product", "simulation", "opengear"]
made_by: "sim_pages"
---

# D6203 — D6203A stereo A-to-AES converter: pick-and-place programs

**▶ [Open the D6203 simulation](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203)** — front panel, operator tutorial, one second in slow motion, block diagram, schematics and how each control drives the firmware

|  |  |
|---|---|
| Type | product (simulated) |
| Family | openGear |
| Year | [2008\|41](https://wardbecksystems.github.io/WBSps.ca/PAGES/Year-2008.html) |
| Depth | Hardware model |
| Simulation tabs | [Simulator](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#sim) · [Tutorial](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#tutorial) · [One second](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#second) · [Placement (PNP)](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#pnp) · [Block diagram](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#block) · [Schematics](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#schematic) · [Software](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#software) · [Findings](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6203#findings) |
| Archive folder | `#OPENGEAR #SERIES/D6203 - #Master #OPENGEAR` |

## What it is

This folder holds only the issue 2 and issue 3 pick-and-place programs for the D6203A openGear analog-to-AES converter. The plugin draws the board from those placements and runs the card itself (AK5394A, reference fallback, CAL) from the V104 firmware in the sibling D6203A folder.

## In the simulation

- Board drawn from the PNP program, issue 2 vs 3 diff
- Analog level → dBFS with H1/H2 headroom
- Reference fallback and chirp from the real 175 µs loop
- CAL self-calibration timing
- DIP switch and DashBoard

This page was made from the device simulation because the archive database has no device page for D6203. See the [simulation index](https://wardbecksystems.github.io/WBSps.ca/siumulation-index.html) for every simulated product.
