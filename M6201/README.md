---
type: "product"
code: "M6201"
title: "embedded audio AGC card, openGear: engineering design"
category: "openGear"
year: 2008
tags: ["product", "simulation", "opengear"]
made_by: "sim_pages"
---

# M6201 — embedded audio AGC card, openGear: engineering design

**▶ [Open the M6201 simulation](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201)** — front panel, operator tutorial, one second in slow motion, block diagram, schematics and how each control drives the firmware

|  |  |
|---|---|
| Type | product (simulated) |
| Family | openGear |
| Year | [2008\|41](https://wardbecksystems.github.io/WBSps.ca/PAGES/Year-2008.html) |
| Depth | Hardware model |
| Simulation tabs | [Simulator](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#sim) · [Tutorial](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#tutorial) · [One second](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#second) · [Block diagram](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#block) · [Schematics](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#schematic) · [Software](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#software) · [Findings](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=m6201#findings) |
| Archive folder | `#OPENGEAR #SERIES/M6201 - #Engineering #OPENGEAR` |

## What it is

The M6201 was designed as an “Embedded Audio AGC”: de-embed SDI audio, level it with AGC, compressor, gate and leveller in a SHARC DSP, and re-embed it, with an optional Dolby decoder and optional video delay in DDR memory. Only the functional drawing and the P-CAD design survive; the model runs the idea with design-intent controls.

## In the simulation

- Purpose recovered from the functional drawing’s title block
- Leveller, gate and compressor over one second
- DDR video-delay capacity per format
- Board drawn to scale from the netlist’s parts

This page was made from the device simulation because the archive database has no device page for M6201. See the [simulation index](https://wardbecksystems.github.io/WBSps.ca/siumulation-index.html) for every simulated product.
