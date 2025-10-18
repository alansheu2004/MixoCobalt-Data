read_output("final_nomixo2");
read_output("final_static2");
read_output("final_nomixo2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
read_output("final_static2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
Z = final_nomixo2_zl;

times = {61:152, 153:244, 245:335, [336:366 1:60]};
time_names = ["Spring", "Summer", "Autumn", "Winter"];

function season = mon2season(mon)
    season = zeros(size(mon));
    season = season + 1 * ismember(month(mon), [3 4 5]);
    season = season + 2 * ismember(month(mon), [6 7 8]);
    season = season + 3 * ismember(month(mon), [9 10 11]);
    season = season + 4 * ismember(month(mon), [12 1 2]);
end

t = tiledlayout(3, 4, TileSpacing="compact");

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PRIMARY PRODUCTION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

mean3 = @(a,b,c) mean([a b c], 2);

batspp = readtable('bats/batspp.csv');
batspp = batspp(:, ["Date", "Depth", "QF1_Depth", ...
    "lt1", "QF5_it1", "lt2", "QF6_lt2", "lt3", "QF7_lt3"]);
batspp = batspp(year(batspp.Date)>=2000 & year(batspp.Date)<2010, :);
batspp = batspp(batspp.QF1_Depth==2 & batspp.QF5_it1==2 & ...
    batspp.QF6_lt2==2 & batspp.QF7_lt3==2, :);
batspp = [batspp rowfun(mean3, batspp(:,["lt1", "lt2", "lt3"]), ...
    OutputVariableNames="lt_mean")];
batspp.Season = mon2season(batspp.Date);

factor = 12.011 * 1000 * 60 * 60 * 24;
pp_nomixo = factor * final_nomixo2_pp_raw;
pp_static = factor * final_static2_pp_raw;

for i = 1:length(times)
    time = times{i};

    batspp_season = batspp(batspp.Season == i, :);

    nexttile;
    xline(0);
    hold on;
    scatter(batspp_season.lt_mean, batspp_season.Depth, 60, "Marker", ".", "MarkerEdgeAlpha", 0.5)
    plot(mean(pp_nomixo(:,time), 2), Z, "LineWidth", 1.5, "LineStyle", "--");
    plot(mean(pp_static(:,time), 2), Z, "LineWidth", 1.5);
    hold off;

    set(gca ,'ydir','reverse');
    set(gca, 'YScale', 'log')
    set(gca, 'XAxisLocation', 'top')
    grid on;
    grid minor;
    grid minor;
    ylim([0.8 500]);
    xlim([-2.5 30]);

    yticks([1 10 100])
    if i==1
        ylabel({"Depth (m)"})
        xl = xlabel({"NPP", "(mgC m^{-3} day^{-1})"});
        yticklabels([1 10 100])
    else
        yticklabels([])
    end

    title(time_names(i));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% NITRATE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

batsno3 = readtable('bats/batsbottles.csv');
batsno3 = batsno3(:, ["yyyymmdd", "Depth", "NO3_plus_NO2", "QF_NO3_NO2", "NO2", "QF_NO2"]);
batsno3.Date = datetime(batsno3.yyyymmdd, "ConvertFrom", "yyyymmdd");
batsno3 = batsno3(year(batsno3.Date)>=2000 & year(batsno3.Date)<2010, :);
batsno3 = batsno3(batsno3.QF_NO3_NO2==2 & batsno3.QF_NO2==2, :);
batsno3 = [batsno3 rowfun(@minus, batsno3(:,["NO3_plus_NO2", "NO2"]), OutputVariableNames="NO3")];
batsno3.Season = mon2season(batsno3.Date);
factor = (1/1000) * 1025;
batsno3.NO3 = factor * batsno3.NO3;

factor = 1000;
no3_nomixo = factor * final_nomixo2_no3_raw;
no3_static = factor * final_static2_no3_raw;

for i = 1:length(times)
    time = times{i};

    batsno3_season = batsno3(batsno3.Season == i, :);

    nexttile;
    xline(0);
    hold on;
    scatter(batsno3_season.NO3, batsno3_season.Depth, 60, "Marker", ".", "MarkerEdgeAlpha", 0.5)
    plot(mean(no3_nomixo(:,time), 2), Z, "LineWidth", 1.5, "LineStyle", "--");
    plot(mean(no3_static(:,time), 2), Z, "LineWidth", 1.5);
    hold off;

    set(gca ,'ydir','reverse');
    set(gca, 'YScale', 'log')
    set(gca, 'XScale', 'log')
    set(gca, 'XAxisLocation', 'top')
    grid on;
    grid minor;
    grid minor;
    ylim([0.8 500]);
    xlim([1e-2 12]);
    % xlim([-1 12]);

    yticks([1 10 100])
    if i==1
        ylabel({"Depth (m)"})
        xl = xlabel({"Nitrate", "(mmol m^{-3})"});
        yticklabels([1 10 100])
    else
        yticklabels([])
    end
    % title(time_names(i));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PHOSPHATE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

batspo4 = readtable('bats/batsbottles.csv');
batspo4 = batspo4(:, ["yyyymmdd", "Depth", "PO4", "QF_PO4"]);
batspo4.Date = datetime(batspo4.yyyymmdd, "ConvertFrom", "yyyymmdd");
batspo4 = batspo4(year(batspo4.Date)>=2000 & year(batspo4.Date)<2010, :);
batspo4 = batspo4(batspo4.QF_PO4==2, :);
batspo4.Season = mon2season(batspo4.Date);
factor = (1/1000) * 1025;
batspo4.PO4 = factor * batspo4.PO4;

factor = 1000;
po4_nomixo = factor * final_nomixo2_po4_raw;
po4_static = factor * final_static2_po4_raw;

for i = 1:length(times)
    time = times{i};

    batspo4_season = batspo4(batspo4.Season == i, :);

    nexttile;
    xline(0);
    hold on;
    scatter(batspo4_season.PO4, batspo4_season.Depth, 60, "Marker", ".", "MarkerEdgeAlpha", 0.5)
    plot(mean(po4_nomixo(:,time), 2), Z, "LineWidth", 1.5, "LineStyle", "--");
    plot(mean(po4_static(:,time), 2), Z, "LineWidth", 1.5);
    hold off;

    set(gca ,'ydir','reverse');
    set(gca, 'YScale', 'log')
    set(gca, 'XScale', 'log')
    set(gca, 'XAxisLocation', 'top')
    grid on;
    grid minor;
    grid minor;
    ylim([0.8 500]);
    xlim([1e-3 1]);
    % xlim([-0.1 1]);

    yticks([1 10 100])
    if i==1
        ylabel({"Phosphate (mmol m^{-3})", "by Depth (m)"})
        xl = xlabel({"Phosphate", "(mmol m^{-3})"});
        yticklabels([1 10 100])
    else
        yticklabels([])
    end

    % title(time_names(i));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% CARBON EXPORT
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% batsepc = readtable('bats/batsflux.csv');
% batsepc = batsepc(:, ["Date_recovered", "Depth", "C_avg"]);
% batsepc.Date = datetime(batsepc.Date_recovered, "InputFormat", "yyyy-MM-dd'T'HH:mm'Z'");
% batsepc = batsepc(year(batsepc.Date)>=2000 & year(batsepc.Date)<2010, :);
% batsepc.Month = month(batsepc.Date);
% 
% factor = 12.011 * 1000 * 60 * 60 * 24;
% epc_nomixo = permute(mean(final_nomixo2_epc100(2:3,2:3,:), [1 2]), [3 1 2]);
% epc_static = permute(mean(final_static2_epc100(2:3,2:3,:), [1 2]), [3 1 2]);
% epc_nomixo = factor * epc_nomixo;
% epc_static = factor * epc_static;
% 
% nexttile([1 4])
% xline(0);
% hold on;
% scatter(batsepc.Month, batsepc.C_avg, 80, "Marker", ".")
% plot(epc_nomixo, "LineWidth", 1.5);
% plot(epc_static, "LineWidth", 1.5);
% hold off;
% 
% grid on;
% xlim([0.5 12.5]);
% ylim([0 150]);
% set(gca,'xtick', 1:12)
% months = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
% xticklabels(months)
% ylabel({"Carbon Export", "(mgC m^{-2} day{-1})"})


l = legend(["", "Observed", "No Mixo.", "Static Mixo."]);
l.Layout.Tile = "south";