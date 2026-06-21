/* Quartus II 64-Bit Version 11.1 Build 259 01/25/2012 Service Pack 2 SJ Full Version */
JedecChain;
	FileRevision(JESD32A);
	DefaultMfr(6E);

	P ActionCode(Cfg)
		Device PartName(EP4SGX230KF40) Path("C:/altera/11.1/kits/SIVGX230_11_1/board_update_portal_onChip50/") File("s4gx230_fpga_bup.sof") MfrSpec(OpMask(1));
	P ActionCode(Ign)
		Device PartName(EPM2210) MfrSpec(OpMask(0));

ChainEnd;

AlteraBegin;
	ChainType(JTAG);
AlteraEnd;
