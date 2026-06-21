This directory contains files pertaining to signal integrity for the 
Stratix IV GX FPGA Development kit.

---------- Simulation and Correlation ------------

For simulation there is a HyperLynx file for the board.  Included is
an IBIS file for the chip standard design.  A signal integrity report
is included showing the correlation between simulations and measurements.

---------- System Timing for Memories ------------

This directory contains files you can add to your QuartusII project to 
fill in the board trace model information.  

You must use the same naming conventions for the signals as are available 
in the golden top for the board.

Simply paste all of the uncommented lines to the end of the .qsf file 
for your project and the data for the board trace models will be populated.

In addition the slew rates are included for the interfaces in the 
s4gx_memory_slew_rates.xls file.


