read_output("final_static2", 1, "data/no-don");
[mld, mld_z] = get_mld("final_static2");

Z = final_static2_zl;
green = [119, 172, 48] / 255;
white = [1 1 1];
autohetmap = [linspace(white(1), green(1))' linspace(white(2), green(2))' linspace(white(3), green(3))'];

plot_tracer_daily(final_static2_chl_raw * 10^6, Z)
hold on
plot(mld, "LineWidth", 1.5, "LineStyle", "-", "Color", "black")
yline(Z([28 35]), "LineWidth", 1.5, "LineStyle", "--", "Color", "black")
hold off
% set(gca,'ColorScale','log')
colormap(autohetmap)


legend(["", "Mixed Layer Depth", "Deep Chlorophyll Maximum"], "Location", "southeast")

% monthnames = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
% set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)

title("Chlorophyll Concentration (mg Chl m^{-3})")