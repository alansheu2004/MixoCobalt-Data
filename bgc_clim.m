% read_output("final_nomixo2")
% read_output("final_static2")
% read_output("final_med2")
% 
% read_output("final_nomixo2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
% read_output("final_static2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
% read_output("final_med2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
% 
% read_output("final_nomixo2", 1, "data", "20040101.ocean_cobalt_sfc.nc")
% read_output("final_static2", 1, "data", "20040101.ocean_cobalt_sfc.nc")
% read_output("final_med2", 1, "data", "20040101.ocean_cobalt_sfc.nc")
% 
% read_output("bgc_nomixo2")
% read_output("bgc_static2")
% read_output("bgc_med2")

Z = final_med2_zl;
zi = width_from_mid(Z);

month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};

t = tiledlayout(1, 2);

export_nomixo = permute(mean(final_nomixo2_epc100(2:3,2:3,:), [1 2]), [3 1 2]);
export_static = permute(mean(final_static2_epc100(2:3,2:3,:), [1 2])    , [3 1 2]);
export_med = permute(mean(final_med2_epc100(2:3,2:3,:), [1 2]), [3 1 2]);

factor = 12.011 * 1000 * 60 * 60 * 24;
exports = 100*[(export_static-export_nomixo)./export_nomixo (export_med-export_nomixo)./export_nomixo];
exports = 100*[(export_static-export_nomixo) (export_med-export_nomixo)];
exports = [exports(12,:); exports];
plot(0:12, exports);
% ylim([0 40])
title("Changes in Carbon Export at 100m due to Mixotrophy ");
ylabel("% Change in Carbon Export");
xticks(0:11);
xticklabels(month);
legend(["Static Mixo.", "Dynamic Mixo."])
grid on;