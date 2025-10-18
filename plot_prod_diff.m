read_output("final_med2")
read_output("final_static2")
read_output("bats_final_year2")
[mld, mld_z] = get_mld("bats_final_year2");
Z = final_med2_zl;
zi = width_from_mid(Z);

month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};

green = [119, 172, 48] / 255;
white = [1 1 1];
purple = [126, 47, 142] / 255;
blue = [0	0.447	0.741];
autohetmap = [linspace(purple(1), white(1))' linspace(purple(2), white(2))' linspace(purple(3), white(3))'];
autohetmap = [autohetmap; linspace(white(1), green(1))' linspace(white(2), green(2))' linspace(white(3), green(3))'];
autohetmap = [autohetmap(1:80, :); autohetmap(121:200, :)];

tiledlayout(2, 4, TileSpacing="compact")

nexttile([1 2]);
plot_tracer_daily(final_med2_psi_mx, Z)
hold on
plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
clim([0 1])
colorbar off
cb = colorbar("northoutside");
hold off
title(cb, "Dynamic Investment Strategy (\psi)", FontSize=11, FontWeight="bold")
colormap(autohetmap)
text(8, 1.25, "(a)", ...
        HorizontalAlignment="left", VerticalAlignment="top", ...
        FontWeight="bold", FontSize=12)
xlabel("")
xticklabels("       " + month)

nexttile([1 2]);
factor = 60 * 60 * 24 * (106/16) * 12.011 * 1000;
plot_tracer_daily(factor * (final_med2_jprod_nmx_auto_spec - final_med2_jprod_nmx_hetero_spec) ./ zi, Z)
hold on
plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
clim([-18 18])
colorbar off
cb = colorbar("northoutside");
hold off
title(cb, {"Photo-Specific and Phago-Specific", "Production Difference (mg C m^{-3} day^{-1})"}, FontSize=11, FontWeight="bold")
colormap(autohetmap)
ylabel("");
text(8, 1.25, "(b)", ...
        HorizontalAlignment="left", VerticalAlignment="top", ...
        FontWeight="bold", FontSize=12)
xlabel("")
xticklabels("       " + month)

% nexttile([1 2]);
% factor = 60 * 60 * 24 * (106/16) * 12.011 * 1000;
% auto = max(final_static2_jprod_nmx_auto, 0);
% hetero = max(final_static2_jprod_nmx_hetero, 0);
% plot_tracer_daily(auto./(auto + hetero), Z)
% hold on
% plot(mld, "LineWidth", 1, "LineStyle", "-", "Color", "black")
% yline(Z([28 35]), "LineWidth", 1, "LineStyle", "--", "Color", "black")
% clim([0 1])
% hold off
% title({"(B) Photo-Specific and Phago-Specific", "Production Diff. (mg C m^{-3} day^{-1})"})
% colormap(autohetmap)
% ylabel("");
% set(gca, "YTickLabel", {""});

l = legend(["", "Mixed Layer Depth", "Deep Chlorophyll Maximum"], "location", "southeast");

nexttile(6, [1, 2]);
avg_psi = sum(final_med2_nmx .* zi .* final_med2_psi_mx, 1) ./ sum(final_med2_nmx .* zi, 1);
yline(0.5, LineWidth=0.25);
hold on
plot(avg_psi, LineWidth=1);
yline(mean(avg_psi), LineWidth=1, LineStyle="--", Color=blue);
hold off
set(gca,'xtick',linspace(1,366,13))
month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
xticklabels("       " + month)
ylabel("Psi (\psi)");
xlim([1 366]);
ylim([0 1]);
grid on;
title("Biomass-Weighted Average Strategy")
text(8, 0.975, "(c)", ...
        HorizontalAlignment="left", VerticalAlignment="top", ...
        FontWeight="bold", FontSize=12)
xtickangle(0)