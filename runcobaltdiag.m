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
HOT_nsmz    = [HOT_nsmz    HOT_nsmz   ];
BATS_nsmz   = [BATS_nsmz   BATS_nsmz  ];
HOT_thetao  = [HOT_thetao  HOT_thetao ];
BATS_thetao = [BATS_thetao BATS_thetao];
HOT_so      = [HOT_so      HOT_so     ];
BATS_so     = [BATS_so     BATS_so    ];

T = 366;
x1 = 1:(2*T);
x2 = T/12 * (0.5:23.5);
movmean_time = 2;

tiledlayout(2, 3);

nexttile;
semilogy(x2, HOT_no3(1, :), Color="red", LineStyle="-", LineWidth=1);
hold on;
semilogy(x1, movmean(hot_temp_salt_no3_raw(1, :), movmean_time), Color="red", LineStyle="--", LineWidth=1);
semilogy(x2, BATS_no3(1, :), Color="blue", LineStyle="-", LineWidth=1);
semilogy(x1, movmean(bats_temp_salt_no3_raw(1, :), movmean_time), Color="blue", LineStyle="--", LineWidth=1);
xline(T, LineStyle="--");
hold off
title("NO_3");
xlabel("Time (days)");
ylabel("mol/kg")
legend("Liu et al. (HOT)", "Eta = 0 (HOT)", "Liu et al. (BATS)", "Eta = 0 (BATS)")

nexttile;
plot(x2, HOT_nsm(1, :), Color="red", LineStyle="-", LineWidth=1);
hold on;
plot(x1, movmean(hot_temp_salt_nsm(1, :), movmean_time), Color="red", LineStyle="--", LineWidth=1);
plot(x2, BATS_nsm(1, :), Color="blue", LineStyle="-", LineWidth=1);
plot(x1, movmean(bats_temp_salt_nsm(1, :), movmean_time), Color="blue", LineStyle="--", LineWidth=1);
xline(T, LineStyle="--");
hold off
title("Small Phytoplankton");
xlabel("Time (days)");
ylabel("mol/kg")

nexttile;
plot(x2, HOT_nsmz(1, :), Color="red", LineStyle="-", LineWidth=1);
hold on;
plot(x1, movmean(hot_temp_salt_nsmz(1, :), movmean_time), Color="red", LineStyle="--", LineWidth=1);
plot(x2, BATS_nsmz(1, :), Color="blue", LineStyle="-", LineWidth=1);
plot(x1, movmean(bats_temp_salt_nsmz(1, :), movmean_time), Color="blue", LineStyle="--", LineWidth=1);
xline(T, LineStyle="--");
hold off
title("Small Zooplankton");
xlabel("Time (days)");
ylabel("mol/kg")

nexttile;
plot(x2, HOT_thetao(1, :), Color="red", LineStyle="-", LineWidth=1);
hold on;
plot(x1, movmean(hot_temp_salt_thetao(1, :), movmean_time), Color="red", LineStyle="--", LineWidth=1);
plot(x2, BATS_thetao(1, :), Color="blue", LineStyle="-", LineWidth=1);
plot(x1, movmean(bats_temp_salt_thetao(1, :), movmean_time), Color="blue", LineStyle="--", LineWidth=1);
xline(T, LineStyle="--");
hold off
title("Temperature");
xlabel("Time (days)");
ylabel("deg C")

nexttile;
plot(x2, HOT_so(1, :), Color="red", LineStyle="-", LineWidth=1);
hold on;
plot(x1, movmean(hot_temp_salt_so(1, :), movmean_time), Color="red", LineStyle="--", LineWidth=1);
plot(x2, BATS_so(1, :), Color="blue", LineStyle="-", LineWidth=1);
plot(x1, movmean(bats_temp_salt_so(1, :), movmean_time), Color="blue", LineStyle="--", LineWidth=1);
xline(T, LineStyle="--");
hold off
title("Salinity");
xlabel("Time (days)");
ylabel("psu")
