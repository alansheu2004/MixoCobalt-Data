% read_output("dynamicpsi01year2")
% [mld, mld_z] = get_mld("bats_final_year2");
dcm = 28:35;
Z = dynamicpsi01year2_zl;

sfc_psi = mean(dynamicpsi01year2_psi_mx(1:24, 1:end), 1);
dcm_psi = mean(dynamicpsi01year2_psi_mx(34:37, 1:end), 1);

sfc_bact = mean(dynamicpsi01year2_nbact(1:24, 1:end) + dynamicpsi01year2_nsm(1:24, 1:end), 1);
dcm_bact = mean(dynamicpsi01year2_nbact(dcm, 1:end) + dynamicpsi01year2_nsm(dcm, 1:end), 1);

t = tiledlayout(2, 1, "TileSpacing","compact");
colormap hsv

nexttile;
scatter(sfc_bact, sfc_psi, 15, 1:366, "filled");
% ylim([0 1])
xlabel("Prey Biomass");
ylabel("Psi");
title("Mixed Layer");

colorbar( ...
    'XTickLabel', {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}, ...
    'XTick', 1+30.5*(0:11))

nexttile;
scatter(dcm_bact, dcm_psi, 15, 1:366, "filled");
% ylim([0 1])
xlabel("Prey Biomass");
ylabel("Psi");
title("DCM");

colorbar( ...
    'XTickLabel', {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}, ...
    'XTick', 1+30.5*(0:11))