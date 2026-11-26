/**
 * Filename:  readme.txt
 *
 * Revision History:
 *    Glenn Greig (12 Aug 2005)
 *       Created
 */

This directory holds software library source code for Gear products 
developed on the Atmel AT90CAN128 processor.

This directory is for shared code only.
Product-specific files should be kept in product-specific directories.

To avoid circular dependencies, please observe the following dependency rules:

common    - may only depend on other files in common
params    - may only depend on other files in params or common
framework - may only depend on other files in framework, params or common

Your application may depend on all of these.
