read_output("final_nomixo2")
read_output("final_static2")
read_output("final_med2")

Z = final_med2_zl;

factor = (106/16) * 12.011 * 1000 * 1025;

bact_nomixo = factor * trapz(Z, final_nomixo2_nbact);
bact_static = factor * trapz(Z, final_static2_nbact);
bact_med = factor * trapz(Z, final_med2_nbact);

sm_nomixo = factor * trapz(Z, final_nomixo2_nsm);
sm_static = factor * trapz(Z, final_static2_nsm);
sm_med = factor * trapz(Z, final_med2_nsm);

di_nomixo = factor * trapz(Z, final_nomixo2_ndi);
di_static = factor * trapz(Z, final_static2_ndi);
di_med = factor * trapz(Z, final_med2_ndi);

lg_nomixo = factor * trapz(Z, final_nomixo2_nlg);
lg_static = factor * trapz(Z, final_static2_nlg);
lg_med = factor * trapz(Z, final_med2_nlg);

mx_nomixo = factor * trapz(Z, final_nomixo2_nmx);
mx_static = factor * trapz(Z, final_static2_nmx);
mx_med = factor * trapz(Z, final_med2_nmx);

smz_nomixo = factor * trapz(Z, final_nomixo2_nsmz);
smz_static = factor * trapz(Z, final_static2_nsmz);
smz_med = factor * trapz(Z, final_med2_nsmz);

mdz_nomixo = factor * trapz(Z, final_nomixo2_nmdz);
mdz_static = factor * trapz(Z, final_static2_nmdz);
mdz_med = factor * trapz(Z, final_med2_nmdz);

lgz_nomixo = factor * trapz(Z, final_nomixo2_nlgz);
lgz_static = factor * trapz(Z, final_static2_nlgz);
lgz_med = factor * trapz(Z, final_med2_nlgz);

month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};

t = tiledlayout(2, 7, TileSpacing="compact", TileIndexing="rowmajor");

nexttile;
plot(bact_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(bact_static, LineWidth=1.5, LineStyle="--");
plot(bact_med, LineWidth=1.5);
hold off
title("Bact.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels({""})
ylabel({"Integrated Biomass (mg C m^{-2})"})
grid on

nexttile;
plot(sm_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(sm_static, LineWidth=1.5, LineStyle="--");
plot(sm_med, LineWidth=1.5);
hold off
title("Sm. Phyto.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels({""})
grid on

% nexttile;
% plot(di_nomixo);
% hold on
% plot(di_static);
% plot(di_med);
% hold off
% ylabel("Diazotrophs");
% % ylim([0 inf])
% grid on

nexttile;
plot(lg_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(lg_static, LineWidth=1.5, LineStyle="--");
plot(lg_med, LineWidth=1.5);
hold off
title("Lg. Phyto.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels({""})
grid on

nexttile;
plot(smz_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(smz_static, LineWidth=1.5, LineStyle="--");
plot(smz_med, LineWidth=1.5);
hold off
title("Sm. Zoo.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels({""})
grid on

nexttile;
plot(mdz_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(mdz_static, LineWidth=1.5, LineStyle="--");
plot(mdz_med, LineWidth=1.5);
hold off
title("Med. Zoo.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels({""})
grid on

nexttile;
plot(lgz_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(lgz_static, LineWidth=1.5, LineStyle="--");
plot(lgz_med, LineWidth=1.5);
hold off
title("Lg. Zoo.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels({""})
grid on

nexttile;
plot(mx_nomixo, LineWidth=1.5, LineStyle=":");
hold on
plot(lg_static, LineWidth=1.5, LineStyle="--");
plot(lg_med, LineWidth=1.5);
hold off
title("Mixo.");
% ylim([0 inf])
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
grid on


l = legend(["No Mixotroph", "Static Mixotroph" "Dynamic Mixotroph"]);
l.Layout.Tile = 14;


%%% Relative

nexttile;
yline(0);
hold on
plot(0);
plot(100 * (bact_static - bact_nomixo) ./ bact_nomixo, LineWidth=1.5, LineStyle="--");
plot(100 * (bact_med - bact_nomixo) ./ bact_nomixo, LineWidth=1.5);
hold off
ylim([-50 50])
% ylabel("Bacteria")
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
ylabel("% Change from No Mixotroph");
grid on

nexttile;
yline(0);
hold on
plot(0);
plot(100 * (sm_static - sm_nomixo) ./ sm_nomixo, LineWidth=1.5, LineStyle="--");
plot(100 * (sm_med - sm_nomixo) ./ sm_nomixo, LineWidth=1.5);
hold off
ylim([-25 25])
% ylabel("Small Phytoplankton");
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
grid on

% nexttile;
% yline(0);
% hold on
% plot(100 * (di_static - di_nomixo) ./ di_nomixo, LineWidth=1.5, LineStyle="--");
% plot(100 * (di_med - di_nomixo) ./ di_nomixo, LineWidth=1.5);
% hold off
% ylim([-75 75])
% ylabel("Diazotrophs");

nexttile;
yline(0);
hold on
plot(0);
plot(100 * (lg_static - lg_nomixo) ./ lg_nomixo, LineWidth=1.5, LineStyle="--");
plot(100 * (lg_med - lg_nomixo) ./ lg_nomixo, LineWidth=1.5);
hold off
ylim([-75 75])
% ylabel("Large Phytoplankton");
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
grid on

nexttile;
yline(0);
hold on
plot(0);
plot(100 * (smz_static - smz_nomixo) ./ smz_nomixo, LineWidth=1.5, LineStyle="--");
plot(100 * (smz_med - smz_nomixo) ./ smz_nomixo, LineWidth=1.5);
hold off
ylim([-25 25])
% ylabel("Small Zooplankton");
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
grid on

nexttile;
yline(0);
hold on
plot(0);
plot(100 * (mdz_static - mdz_nomixo) ./ mdz_nomixo, LineWidth=1.5, LineStyle="--");
plot(100 * (mdz_med - mdz_nomixo) ./ mdz_nomixo, LineWidth=1.5);
hold off
ylim([-25 25])
% ylabel("Medium Zooplankton");
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
grid on

nexttile;
yline(0);
hold on
plot(0);
plot(100 * (lgz_static - lgz_nomixo) ./ lgz_nomixo, LineWidth=1.5, LineStyle="--");
plot(100 * (lgz_med - lgz_nomixo) ./ lgz_nomixo, LineWidth=1.5);
hold off
ylim([-20 20])
% ylabel("Large Zooplankton");
set(gca,'xtick',linspace(1,366,13))
xlim([1 366])
xticklabels(month)
grid on


