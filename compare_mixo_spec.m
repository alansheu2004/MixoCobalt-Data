clf;
read_output("iron_dep2")

Z = iron_dep2_zl;

tiledlayout(2, 2);

nexttile;
X = log(iron_dep2_no3_raw(:));
Y = iron_dep2_jprod_nmx_auto(:);
C = iron_dep2_irr_mix(:);
scatter(X,Y,[],C);
xlabel("Nitrate")
ylabel("Autotroph Production")
colorbar;

nexttile;
X = log(iron_dep2_no3_raw(:));
Y = iron_dep2_jprod_nmx_hetero(:);
C = iron_dep2_irr_mix(:);
scatter(X,Y,[],C);
xlabel("Nitrate")
ylabel("Heterotroph Production")
colorbar;

nexttile;
X = iron_dep2_nbact(:) + 0.25*iron_dep2_nsm(:);
Y = iron_dep2_jprod_nmx_hetero(:);
C = iron_dep2_irr_mix(:);
scatter(X,Y,[],C);
xlabel("Prey Biomass")
ylabel("Heterotroph Production")
colorbar;

nexttile;
X = log(iron_dep2_no3_raw(:));
Y = iron_dep2_psi_mx(:);
C = iron_dep2_irr_mix(:);
scatter(X,Y,[],C);
xlabel("Nitrate")
ylabel("Psi")
colorbar;