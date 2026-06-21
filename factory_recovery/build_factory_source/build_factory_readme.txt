
build_factory_source: For advanced users

	The build_restore.sh script generates the restore 
	factory flash files from files created by various Altera tools.	


 This directory contains the files used to build the BUP restore flash object file. 

 Build_restore.sh script commands may be run individually at a unix, linux, or Nios II EDS command shell.

 s4gx230_fpga_bup hardware sof files from the project directories are converted
 using Nios II Tool sof2flash to attain flash files:

sof2flash --offset=0x020000 --input=s4gx230_fpga_bup.sof --output=s4gx230_fpga_bup.flash --pfl --optionbit=0x18000 --programmingmode=PS
sof2flash --offset=0xAC0000 --input=bts_config.sof       --output=bts_config.flash       --pfl --optionbit=0x18000 --programmingmode=PS

 s4gx230_fpga_bup software - run make flash from the app\web_server dir 
 after running make to build software elf

make flash


 actual rebuilding script of restore files can happen here for the end user:

 For eventual memory map - cat flash files

cat boot_code.flash pfl_bits.srec s4gx230_fpga_bup.srec bts_config.srec s4gx230_html.flash ext_flash.flash> temp_restore.flash

 delete unnecessary s-records after concatenation:
 
sed '/^S[05789]/ d' temp_restore.flash > restore_s4gx230_fpga_bup.flash 

 delete temp files 
rm -f temp_restore.flash


 To restore flash after building the restore files, follow instructions as specified in  
 the Getting Started User's Guide, Page A-4: "Restoring the Flash Device with the Factory Settings"

 Note that the flash files may also be programmed individually using nios2-flash-programmer as follows:

 nios2-flash-programmer -b 0x08000000 s4gx230_html.flash
 nios2-flash-programmer -b 0x08000000 s4gx230_fpga_bup.flash
 nios2-flash-programmer -b 0x08000000 bts_config.flash
 nios2-flash-programmer -b 0x08000000 ext_flash.flash.flash
 nios2-flash-programmer -b 0x08000000 pfl_bits.flash
 nios2-flash-programmer -b 0x08000000 boot_code.flash

 For proper restore to work, the board FPGA should still also be one-time configured as described in 
 the User's Guide, entitled: "Restoring the Flash Device with the Factory Settings"
 
	Please consult the User Guide for instructions before proceeding!

For more information, please visit the Altera Stratix IV GX Development Kit website located at:

http://www.altera.com/products/devkits/altera/kit-siv-gx.html