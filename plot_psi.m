read_output("final_slow2")
read_output("final_med2")
read_output("final_fast2")
read_output("final_veryfast2")

read_output("bats_final_year2")
[mld, mld_z] = get_mld("bats_final_year2");

Z = final_slow2_zl;

green = [119, 172, 48] / 255;
white = [1, 1, 1];
purple = [126, 47, 142] / 255;

autohetmap = [linspace(purple(1), white(1))' linspace(purple(2), white(2))' linspace(purple(3), white(3))'];
autohetmap = [autohetmap; linspace(white(1), green(1))' linspace(white(2), green(2))' linspace(white(3), green(3))'];
autohetmap = [autohetmap(1:80, :); autohetmap(120:200, :)];

t = tiledlayout(2, 2, "TileSpacing", "tight");
title(t, "Metabolic Strategy (\psi)")

nexttile;
plot_tracer_daily(final_slow2_psi_mx, Z)
hold on
plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
clim([0 1])
hold off
title("\nu = 0.2 day^{-1} (5 Day Response)")
colormap(autohetmap)
colorbar off
xlabel("")
% xticklabels({[]})

nexttile;
plot_tracer_daily(final_med2_psi_mx, Z)
hold on
plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
clim([0 1])
hold off
title("\nu = 1.0 day^{-1} (1 Day Response)")
colormap(autohetmap)
colorbar off
xlabel("")
ylabel("")
% xticklabels({[]})
yticklabels({[]})

nexttile;
plot_tracer_daily(final_fast2_psi_mx, Z)
hold on
plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
clim([0 1])
hold off
title("\nu = 4.0 day^{-1} (6 Hour Response)")
colormap(autohetmap)
colorbar off
% xlabel("")
% ylabel("")
% xticklabels({[]})

nexttile;
plot_tracer_daily(final_veryfast2_psi_mx, Z)
hold on
plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
clim([0 1])
hold off
title("\nu = 24.0 day^{-1} (1 Hour Response)")
colormap(autohetmap)
xlabel("")
ylabel("")
% xticklabels({[]})
yticklabels({[]})

cb = colorbar;
cb.Layout.Tile = "east";

% nexttile([2 4]);
% yline(0.5,"LineStyle","--");
% hold on
% plot(sum(final_slow2_nmx .* zi .* final_slow2_psi_mx, 1) ./ sum(final_slow2_nmx .* zi, 1));
% plot(sum(final_med2_nmx .* zi .* final_med2_psi_mx, 1) ./ sum(final_med2_nmx .* zi, 1));
% plot(sum(final_fast2_nmx .* zi .* final_slow2_psi_mx, 1) ./ sum(final_fast2_nmx .* zi, 1));
% plot(sum(final_veryfast2_nmx .* zi .* final_slow2_psi_mx, 1) ./ sum(final_veryfast2_nmx .* zi, 1));
% hold off
% set(gca,'xtick',linspace(1,366,13))
% month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
% xticklabels(month)
% xlabel("Time");
% ylabel("Psi");
% xlim([1 366]);
% ylim([0 1])
% legend(["", "5 Day Response", "1 Day Response", "6 Hour Response", "1 Hour Response"]);