read_output("iron_dep2")
[mld, mld_z] = get_mld("bats_final_year2");
dcm = 34:35;
Z = iron_dep2_zl;

psi_tracer = iron_dep2_psi_nmx ./ iron_dep2_nmx;
prey_tracer = iron_dep2_nbact + 0.25 * iron_dep2_nsm;
nitrate_tracer = iron_dep2_no3_raw;
phosphate_tracer = iron_dep2_po4_raw;
irr_tracer = iron_dep2_irr_mix;

monthnames = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};

sfc_psi = zeros(1, 366);
dcm_psi = zeros(1, 366);
sfc_prey = zeros(1, 366);
dcm_prey = zeros(1, 366);
sfc_nitrate = zeros(1, 366);
dcm_nitrate = zeros(1, 366);
sfc_phosphate = zeros(1, 366);
dcm_phosphate = zeros(1, 366);
sfc_irr = zeros(1, 366);
dcm_irr = zeros(1, 366);
for t = 1:366
    sfc_psi(t) = trapz(Z(1:mld_z(t)), psi_tracer(1:mld_z(t), t))/range(Z(1:mld_z(t)));
    dcm_psi(t) = trapz(Z(dcm),        psi_tracer(dcm, t))       /range(Z(dcm));
    sfc_prey(t) = trapz(Z(1:mld_z(t)), prey_tracer(1:mld_z(t), t))/range(Z(1:mld_z(t)));
    dcm_prey(t) = trapz(Z(dcm),        prey_tracer(dcm, t))       /range(Z(dcm));
    sfc_nitrate(t) = trapz(Z(1:mld_z(t)), nitrate_tracer(1:mld_z(t), t))/range(Z(1:mld_z(t)));
    dcm_nitrate(t) = trapz(Z(dcm),        nitrate_tracer(dcm, t))       /range(Z(dcm));
    sfc_phosphate(t) = trapz(Z(1:mld_z(t)), phosphate_tracer(1:mld_z(t), t))/range(Z(1:mld_z(t)));
    dcm_phosphate(t) = trapz(Z(dcm),        phosphate_tracer(dcm, t))       /range(Z(dcm));
    sfc_irr(t) = trapz(Z(1:mld_z(t)), irr_tracer(1:mld_z(t), t))/range(Z(1:mld_z(t)));
    dcm_irr(t) = trapz(Z(dcm),        irr_tracer(dcm, t))       /range(Z(dcm));
end

t = tiledlayout(1, 2, "TileSpacing","compact");

window = 91;

nexttile;
hold on
yline(0, LineStyle="--")
plot(mov_corr_diff(sfc_psi, sfc_prey, window), "LineWidth", 1);
plot(mov_corr_diff(sfc_psi, sfc_nitrate, window), "LineWidth", 1);
plot(mov_corr_diff(sfc_psi, sfc_phosphate, window), "LineWidth", 1);
plot(mov_corr_diff(sfc_psi, sfc_irr, window), "LineWidth", 1);
hold off
title("Moving Difference Correlations with Psi in the Mixed Layer: Window Size " + window)
xlim([1 366]);
ylim([-1 1]);
set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)

nexttile;
hold on
yline(0, LineStyle="--")
plot(mov_corr_diff(dcm_psi, dcm_prey, window), "LineWidth", 1);
plot(mov_corr_diff(dcm_psi, dcm_nitrate, window), "LineWidth", 1);
plot(mov_corr_diff(dcm_psi, dcm_phosphate, window), "LineWidth", 1);
plot(mov_corr_diff(dcm_psi, dcm_irr, window), "LineWidth", 1);
hold off
title("Moving Difference Correlations with Psi in the DCM: Window Size " + window)
xlim([1 366]);
ylim([-1 1]);
set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)

l = legend(["","Prey Biomass", "Nitrate", "Phosphate", "Irradiance"], "location", "eastoutside");
l.Layout.Tile = 'east';


