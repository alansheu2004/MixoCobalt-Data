read_output("iron_dep2")
read_output("iota_nomixo2");
[mld, mld_z] = get_mld("bats_final_year2");
dcm = 34:35;
Z = iron_dep2_zl;

iron_dep2_psi_mx = iron_dep2_psi_nmx ./ iron_dep2_nmx;
iota_nomixo2_psi_mx = iota_nomixo2_psi_nmx ./ iota_nomixo2_nmx;

monthnames = {'Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec','Jan','Feb'};

sfc_psi = [];
dcm_psi = [];
for t = 1:366
    sfc_psi = [sfc_psi trapz(Z(1:mld_z(t)), iron_dep2_psi_mx(1:mld_z(t), t))/range(Z(1:mld_z(t)))];
    dcm_psi = [dcm_psi trapz(Z(dcm),        iron_dep2_psi_mx(dcm, t))/range(Z(dcm))];
end

sfc_psi = [sfc_psi(:, 61:end) sfc_psi(:, 1:60)];
dcm_psi = [dcm_psi(:, 61:end) dcm_psi(:, 1:60)];

colormap(tab20c(16))

% comparison_tracer = iron_dep2_nbact + 0.25 * iron_dep2_nsm;
% comparison_tracer2 = iota_nomixo2_nbact + 0.25 * iota_nomixo2_nsm;
% tracername = "Prey Biomass";

comparison_tracer = iron_dep2_no3_raw;
comparison_tracer2 = iota_nomixo2_no3_raw;
tracername = "Nitrate";

comparison_tracer = iron_dep2_po4_raw;
comparison_tracer2 = iota_nomixo2_po4_raw;
tracername = "Phosphate";

% comparison_tracer = iron_dep2_no3_raw - iota_nomixo2_no3_raw;
% comparison_tracer2 = iota_nomixo2_no3_raw;
% tracername = "Difference in Nitrate";

% comparison_tracer = (iron_dep2_nbact + iron_dep2_nsm) - (iota_nomixo2_nbact + iota_nomixo2_nsm);
% comparison_tracer2 = iota_nomixo2_no3_raw;
% tracername = "Difference in Prey";

% comparison_tracer = iron_dep2_no3_raw ./ (iron_dep2_nbact + iron_dep2_nsm);
% tracername = "Nitrate : Prey Biomass Ratio";

sfc_bact = [];
dcm_bact = [];
sfc_bact2 = [];
dcm_bact2 = [];
for t = 1:366
    sfc_bact = [sfc_bact trapz(Z(1:mld_z(t)), comparison_tracer(1:mld_z(t), t))/range(Z(1:mld_z(t)))];
    dcm_bact = [dcm_bact trapz(Z(dcm),        comparison_tracer(dcm, t))/range(Z(dcm))];

    sfc_bact2 = [sfc_bact2 trapz(Z(1:mld_z(t)), comparison_tracer2(1:mld_z(t), t))/range(Z(1:mld_z(t)))];
    dcm_bact2 = [dcm_bact2 trapz(Z(dcm),        comparison_tracer2(dcm, t))/range(Z(dcm))];
end

sfc_bact = [sfc_bact(:, 61:end) sfc_bact(:, 1:60)];
dcm_bact = [dcm_bact(:, 61:end) dcm_bact(:, 1:60)];
sfc_bact2 = [sfc_bact2(:, 61:end) sfc_bact2(:, 1:60)];
dcm_bact2 = [dcm_bact2(:, 61:end) dcm_bact2(:, 1:60)];

% sfc_bact = [];
% dcm_bact = [];
% for t = 1:366
%     sfc_bact = [sfc_bact trapz(Z(1:mld_z(t)), iron_dep2_nbact(1:mld_z(t)) + iron_dep2_nsm(1:mld_z(t)))];
%     dcm_bact = [dcm_bact trapz(Z(dcm), iron_dep2_nbact(dcm) + iron_dep2_nsm(dcm))];
% end

t = tiledlayout(2, 3, "TileSpacing","compact");
nexttile([1, 2]);

xlim([1 366]);
set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)

hold on
yline(0.5, LineStyle="--")

yyaxis right;
plot(sfc_bact, LineWidth=1);
hold on
% plot(sfc_bact2, LineWidth=1, LineStyle="--");
hold off
ylabel(tracername)

yyaxis left;
plot(sfc_psi, LineWidth=1.5);
ylabel("Psi (Mixed Layer)")
ylim([0, 1]);

hold off


nexttile;
scatter(sfc_bact, sfc_psi, 15, 1:366, "filled");
ylim([0 1])
xlabel(tracername);
ylabel("Psi");

colorbar( ...
    'XTickLabel', monthnames, ...
    'XTick', 1+30.5*(0:11))





nexttile([1 2]);

xlim([1 366]);
set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)

hold on
yline(0.5, LineStyle="--")

yyaxis right;
plot(dcm_bact, LineWidth=1);
hold on
% plot(dcm_bact2, LineWidth=1, LineStyle="--");
hold off
ylabel(tracername)

yyaxis left;
plot(dcm_psi, LineWidth=1.5);
ylabel("Psi (DCM)")
ylim([0, 1]);

hold off




nexttile;
scatter(dcm_bact, dcm_psi, 15, 1:366, "filled");
ylim([0 1])
xlabel(tracername);
ylabel("Psi");

colorbar( ...
    'XTickLabel', monthnames, ...
    'XTick', 1+30.5*(0:11))