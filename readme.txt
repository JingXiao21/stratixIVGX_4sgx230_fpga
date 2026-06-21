//+---------------------------------------------------------------------------
//|
//| Stratix IV GX FPGA Development Kit
//| Dev Kit Readme v11.1.0
//|
//+---------------------------------------------------------------------------

This readme.txt file accompanies the Stratix IV GX FPGA Development Kit.

//=============================
//    System Requirements
//=============================

Software Requirements
========================
Demo appliations require the installation of Quartus II v9.1 or later and are
supported on the following operating systems:
   Windows XP SP2 32-bit 
   Windows XP SP2 64-bit
   Windows XP Pro X64 Edition

Hardware Requirements
========================
   Pentium III or later for Windows
   Color display capable of 1024 X 768 pixel resolution
   CD-ROM drive
   One or more of the following I/O ports:
   -  USB port (if using Windows XP or Windows 2000) for 
      USB-Blaster(TM) or MasterBlaster(TM) 
      communications cables, or APU programming unit
   -  Ethernet port with DHCP (for Board Update Portal)
   -  HDMI port display (for bts_video HDMI support)

//=============================
//       Release Notes
//=============================

(1) When using the Board Test System (BTS) GUI with transceivers such as the
    bts_hsmc design it is recommended to press the "Clear" button before 
    pressing the "Start" button to properly reset the system.  It often works
    without this step but sometimes does not.  A non-working symptom is when
    the TX bar graph is non-zero and the RX bar graph is at zero.

(2) The bts_ddr3 and bts_qdr2 projects are ALTMEMPHY-based designs. Separate
    stand-alone "example driver" UniPHY designs for DDR3 are available at 
    www.altera.com

(3) Known Issues with Stratix IV GX FPGA Development Board Reference Manual
    MNL-01043-2.2 August 2010 are:

    (a) Page 2-62 (pdf page 70): Second paragraph under Flash section states,
        "There are two 256 Mbyte die per package with A(25) low selecting the 
        lower die and A(25) high selecting the upper die." but this is only
        true for older dual-die flash p/n PC48F4400P0VB00. This sentence 
        should be removed.  SPR pending
    (b) Table 2-46 (pdf page 57): DDR3BOT_A13 correct pin is AN15 (not AN14)
        ADOQS 10005167
    (c) Table 2-38 (pdf page 48): J2.108 pin connects to signal HSMB_RX_D_P9
        (not HSMB_TX_D_P9).  ADOQS 10006531
    (d) Table 2-38 (pdf page 48): J2.109 pin connects to signal HSMB_TX_D_N9
        (not HSMB_RX_D_N9).  ADOQS 10006531

(4) Known Issues with Schematic 150-0310901-B1 with Title-Block date Friday 
    November 06, 2009 and revision history block date 02/23/2009 are:

    (a) QDRII device symbols have a single p/n listed but actually there
        are three approved part numbers for this board as of this release
        as shown in the Reference Manual for QDRII and the BOM within this
        kit installer's board_design_files directory. ADOQS 10005670

(5) Known Issues with Stratix IV GX FPGA Development Board User's Guide
    UG-01061.21, August 2010:
    
    (a) Page A-2 reads "elf2flash --base=0x08000000 --end=0x0BFFFFFF --reset=0x08820000"
        Should be "elf2flash --base=0x08000000 --end=0x0BFFFFFF --reset=0x0A820000"
	Note: this information is stated correctly in the html link on the BUP.


(6) Stratix IV GX ES silicon and production silicon are not programming file
    compatible.  To determine which device you have you must read the device
    marking itself.

    The Quartus II Programmer will auto-detect both ES and production devices
    and display "230/ES".  After selecting a programming file and selecting
    "configure" The programmer will continue to configure the device
    regardless of whether the programming file and device match.  This will
    continue until completion as normal unless the file was for the wrong
    device type.  At the end Quartus will generate an error saying "CONF DONE
    failed to go high".  Configuration will have failed.  Only a correctly 
    targeted device type will configure successfully.

    For ES device errata please visit www.altera.com

(7) Boards built after July 2010 transitioned from an end-of-life (EOL) Intel 
    dual-die 512-Mb flash PC48F4400P0VB00 to Intel/Numonyx single-die flash
    PC28F512P30BF.  This makes older versions of the Board Update Portal, the 
    Board Test System's bts_config (Flash/SRAM/LCD/UserIO design), and the
    factory recovery binaries to not work correctly.  At this time the default
    files for these designs switched to the single-die flash.  For customers 
    with boards built before this date there are new sub-directories called
    "dual-die-flash" to support these designs for older boards.

    For more information see the User Guide or Reference Manual.  Flash is U32.