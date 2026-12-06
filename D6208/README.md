---
type: "product"
code: "D6208"
title: "D6208A eight-input Dolby decoder, PCB issue 1"
category: "openGear"
year: 2010
tags: ["product", "simulation", "opengear"]
made_by: "sim_pages"
---

# D6208 — D6208A eight-input Dolby decoder, PCB issue 1

**▶ [Open the D6208 simulation](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208)** — front panel, operator tutorial, one second in slow motion, block diagram, schematics and how each control drives the firmware

|  |  |
|---|---|
| Type | product (simulated) |
| Family | openGear |
| Year | [2010\|43](https://wardbecksystems.github.io/WBSps.ca/PAGES/Year-2010.html) |
| Depth | Hardware model |
| Simulation tabs | [Simulator](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#sim) · [Tutorial](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#tutorial) · [One second](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#second) · [Block diagram](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#block) · [Schematics](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#schematic) · [Software](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#software) · [Findings](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=d6208#findings) |
| Archive folder | `#OPENGEAR #SERIES/D6208 - #Engineering #OPENGEAR` |

## What it is

Unreleased openGear design: eight AES inputs, each with a CS8416 receiver and AD1895 SRC, an EP2C35 FPGA, a CAT-559 Dolby decoder module and video genlock. Only the issue-1 P-CAD files exist; the model is built from the netlist and its ECO log, with no firmware.

## In the simulation

- Every input traced from BNC to FPGA ball
- Video-locked Dolby E frame timing
- ECO log of the input renumbering
- What the D6208A adds over the D6207A
- Unconnected nets in issue 1

This page was made from the device simulation because the archive database has no device page for D6208. See the [simulation index](https://wardbecksystems.github.io/WBSps.ca/siumulation-index.html) for every simulated product.
