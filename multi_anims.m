clear;
read_output("HOT", 0, "cobaltdiag", "hotdiag.nc");
read_output("BATS", 0, "cobaltdiag", "batsdiag.nc");
read_output("HOT", 0, "cobaltdiag", "hotdiagtempsalt.nc");
read_output("BATS", 0, "cobaltdiag", "batsdiagtempsalt.nc");
read_output("hot_temp_salt1");
read_output("bats_temp_salt1");
read_output("hot_temp_salt1", 1, "data", "20040101.ocean_daily.nc");
read_output("bats_temp_salt1", 1, "data", "20040101.ocean_daily.nc");
read_output("hot_temp_salt2");
read_output("bats_temp_salt2");
read_output("hot_temp_salt2", 1, "data", "20040101.ocean_daily.nc");
read_output("bats_temp_salt2", 1, "data", "20040101.ocean_daily.nc");

density = 1020;

hot_temp_salt_no3_raw  = [hot_temp_salt1_no3_raw  hot_temp_salt2_no3_raw ];
bats_temp_salt_no3_raw = [bats_temp_salt1_no3_raw bats_temp_salt2_no3_raw];
hot_temp_salt_nsm      = [hot_temp_salt1_nsm      hot_temp_salt2_nsm     ];
bats_temp_salt_nsm     = [bats_temp_salt1_nsm     bats_temp_salt2_nsm    ];
hot_temp_salt_ndi      = [hot_temp_salt1_ndi      hot_temp_salt2_ndi     ];
bats_temp_salt_ndi     = [bats_temp_salt1_ndi     bats_temp_salt2_ndi    ];
hot_temp_salt_nsmz     = [hot_temp_salt1_nsmz     hot_temp_salt2_nsmz    ];
bats_temp_salt_nsmz    = [bats_temp_salt1_nsmz    bats_temp_salt2_nsmz   ];
hot_temp_salt_thetao   = [hot_temp_salt1_thetao   hot_temp_salt2_thetao  ];
bats_temp_salt_thetao  = [bats_temp_salt1_thetao  bats_temp_salt2_thetao ];
hot_temp_salt_so       = [hot_temp_salt1_so       hot_temp_salt2_so      ];
bats_temp_salt_so      = [bats_temp_salt1_so      bats_temp_salt2_so     ];
hot_temp_salt_irr_mix  = [hot_temp_salt1_irr_mix  hot_temp_salt2_irr_mix ];
bats_temp_salt_irr_mix = [bats_temp_salt1_irr_mix bats_temp_salt2_irr_mix];

hot_temp_salt_no3_raw = hot_temp_salt_no3_raw / density;
bats_temp_salt_no3_raw = bats_temp_salt_no3_raw / density;

HOT_no3     = [HOT_no3     HOT_no3    ];
BATS_no3    = [BATS_no3    BATS_no3   ];
HOT_nsm     = [HOT_nsm     HOT_nsm    ];
BATS_nsm    = [BATS_nsm    BATS_nsm   ];
HOT_ndi     = [HOT_ndi     HOT_ndi    ];
BATS_ndi    = [BATS_ndi    BATS_ndi   ];
HOT_nsmz    = [HOT_nsmz    HOT_nsmz   ];
BATS_nsmz   = [BATS_nsmz   BATS_nsmz  ];
HOT_thetao  = [HOT_thetao  HOT_thetao ];
BATS_thetao = [BATS_thetao BATS_thetao];
HOT_so      = [HOT_so      HOT_so     ];
BATS_so     = [BATS_so     BATS_so    ];

T = 366;
x1 = 1:(2*T);
x2 = T/12 * (0.5:23.5);
time_scale = 366 / 12;

xlog = 1;

diag_hot = HOT_no3;
mixo_hot = hot_temp_salt_no3_raw;
diag_bats = BATS_no3;
mixo_bats = bats_temp_salt_no3_raw;
name = "NO_3 (mol/kg)";
file_name = "diag_nitrate";
l_pos = "southwest";
runcobaltdiag_anim();

xlog = 0;

diag_hot = HOT_thetao;
mixo_hot = hot_temp_salt_thetao;
diag_bats = BATS_thetao;
mixo_bats = bats_temp_salt_thetao;
name = "Temperature (degC)";
file_name = "diag_temperature";
l_pos = "southeast";
runcobaltdiag_anim();

diag_hot = HOT_so;
mixo_hot = hot_temp_salt_so;
diag_bats = BATS_so;
mixo_bats = bats_temp_salt_so;
name = "Salinity (psu)";
file_name = "diag_salinity";
l_pos = "northwest";
runcobaltdiag_anim();

diag_hot = HOT_nsm;
mixo_hot = hot_temp_salt_nsm;
diag_bats = BATS_nsm;
mixo_bats = bats_temp_salt_nsm;
name = "Small Phytoplankton (mol N/kg)";
file_name = "diag_sm";
l_pos = "southeast";
runcobaltdiag_anim();

diag_hot = HOT_nsmz;
mixo_hot = hot_temp_salt_nsmz;
diag_bats = BATS_nsmz;
mixo_bats = bats_temp_salt_nsmz;
name = "Small Zooplankton (mol N/kg)";
file_name = "diag_smz";
l_pos = "southeast";
runcobaltdiag_anim();

diag_hot = HOT_ndi;
mixo_hot = hot_temp_salt_ndi;
diag_bats = BATS_ndi;
mixo_bats = bats_temp_salt_ndi;
name = "Diazotrophs (mol N/kg)";
file_name = "diag_di";
l_pos = "southeast";
runcobaltdiag_anim();