---
type: "product"
code: "D6204"
title: "AES-to-analog D/A converter, openGear"
category: "openGear"
year: 2008
tags: ["product", "simulation", "opengear"]
made_by: "sim_pages"
---

# D6204 — AES-to-analog D/A converter, openGear

**▶ [Open the D6204 simulation](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204)** — front panel, operator tutorial, one second in slow motion, block diagram, schematics and how each control drives the firmware

|  |  |
|---|---|
| Type | product (simulated) |
| Family | openGear |
| Year | [2008\|41](https://wardbecksystems.github.io/WBSps.ca/PAGES/Year-2008.html) |
| Depth | Full model |
| Simulation tabs | [Simulator](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#sim) · [Tutorial](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#tutorial) · [One second](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#second) · [Block diagram](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#block) · [Schematics](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#schematic) · [Software](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#software) · [Findings](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6204#findings) |
| Archive folder | `#OPENGEAR #SERIES/D6204 - #PROBLEM #OPENGEAR` |

## What it is

The D6204A turns one 75 Ω AES3 input into two balanced stereo analog pairs and four AES outputs (Ross DAC-8416 / Cobalt 9262). This model runs the V200 AVR firmware and the D6201A-derived FPGA, on the real ISS4 board drawn from its Gerbers. It also settles which of the duplicated #PROBLEM folders is authoritative.

## In the simulation

- ISS4 card from the Gerbers, with clickable EQ and DIP switches
- Calibration traced to a 74HC4053 gain switch
- DEBOUNCE_fs polarity bug: DAC stuck in normal speed
- V200 FPGA self-upload, step by step
- #PROBLEM answer: the hashtag tree is authoritative

This page was made from the device simulation because the archive database has no device page for D6204. See the [simulation index](https://wardbecksystems.github.io/WBSps.ca/siumulation-index.html) for every simulated product.
