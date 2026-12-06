---
type: "product"
code: "T6401"
title: "10-BNC dual-card openGear rear module"
category: "openGear"
year: 2006
tags: ["product", "simulation", "opengear"]
made_by: "sim_pages"
---

# T6401 — 10-BNC dual-card openGear rear module

**▶ [Open the T6401 simulation](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401)** — front panel, operator tutorial, one second in slow motion, block diagram, schematics and how each control drives the firmware

|  |  |
|---|---|
| Type | product (simulated) |
| Family | openGear |
| Year | [2006\|39](https://wardbecksystems.github.io/WBSps.ca/PAGES/Year-2006.html) |
| Depth | Hardware model |
| Simulation tabs | [Simulator](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#sim) · [Tutorial: fitting the T6401](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#tutorial) · [One second, slow motion](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#second) · [Block diagram](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#block) · [Schematics](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#schematic) · [Card-side ID code](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#software) · [Findings](https://wardbecksystems.github.io/WBSps.ca/Github.WardBeckSystems/PRODUCTS/PRODUCTS.OPENGEAR/SIMULATION/?plugin=t6401#findings) |
| Archive folder | `#OPENGEAR #SERIES/T6401 - #Master #OPENGEAR #TERMINATION` |

## What it is

One rear module for two cards: five BNCs each, through P101 and P102. All sixteen AES pins of the two connectors are tied together on the board. Four issues; ISS4 (2012|45) is drawn from its Gerbers, and its PNP still loads the 2006|39 inductor values.

## In the simulation

- ISS4 Gerbers drawn 1:1
- Two MEC1 connectors, two ID pairs
- Seven mating cards
- AES pins bused between the cards
- ISS1 ID 30K9 (the T6201 value)

This page was made from the device simulation because the archive database has no device page for T6401. See the [simulation index](https://wardbecksystems.github.io/WBSps.ca/siumulation-index.html) for every simulated product.
