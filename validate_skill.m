read_output("final_nomixo2");
read_output("final_static2");
read_output("final_nomixo2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
read_output("final_static2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
Z = final_nomixo2_zl;

w = 31;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PRIMARY PRODUCTION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

mean3 = @(a,b,c) mean([a b c], 2);

factor = 12.011 * 1000 * 60 * 60 * 24;

pp_nomixo = smoothdata2(repmat(final_nomixo2_pp_raw, [1 3]), "movmean", {1, w});
pp_nomixo = factor * pp_nomixo(:, 367:(367+365));
pp_static = smoothdata2(repmat(final_static2_pp_raw, [1 3]), "movmean", {1, w});
pp_static = factor * pp_static(:, 367:(367+365));

batspp = readtable('bats/batspp.csv');
batspp = batspp(:, ["Date", "Depth", "QF1_Depth", ...
    "lt1", "QF5_it1", "lt2", "QF6_lt2", "lt3", "QF7_lt3"]);
batspp = batspp(year(batspp.Date)>=2000 & year(batspp.Date)<2010, :);
batspp = batspp(batspp.QF1_Depth==2 & batspp.QF5_it1==2 & ...
    batspp.QF6_lt2==2 & batspp.QF7_lt3==2, :);
batspp = batspp(batspp.Depth <= 100, :);
batspp = [batspp rowfun(mean3, batspp(:,["lt1", "lt2", "lt3"]), ...
    OutputVariableNames="lt_mean")];
batspp.Day = day(batspp.Date, "dayofyear");
batspp.Nomixo = interp2(1:366, [0; Z], [pp_nomixo(1,:); pp_nomixo], batspp.Day, batspp.Depth, "linear");
batspp.Static = interp2(1:366, [0; Z], [pp_static(1,:); pp_static], batspp.Day, batspp.Depth, "linear");

nomixo_corr = corrcoef(batspp.lt_mean, batspp.Nomixo);
static_corr = corrcoef(batspp.lt_mean, batspp.Static);
pp_skill = [
    height(batspp)
    nomixo_corr(1,2)
    static_corr(1,2)
    mean(batspp.Nomixo - batspp.lt_mean)
    mean(batspp.Static - batspp.lt_mean)
    sqrt(mean((batspp.Nomixo - batspp.lt_mean).^2))
    sqrt(mean((batspp.Static - batspp.lt_mean).^2))
];
pp_skill

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% NITRATE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

factor = 1000;
no3_nomixo = smoothdata2(repmat(final_nomixo2_no3_raw, [1 3]), "movmean", {1, w});
no3_nomixo = factor * no3_nomixo(:, 367:(367+365));
no3_static = smoothdata2(repmat(final_static2_no3_raw, [1 3]), "movmean", {1, w});
no3_static = factor * no3_static(:, 367:(367+365));

batsno3 = readtable('bats/batsbottles.csv');
batsno3 = batsno3(:, ["yyyymmdd", "Depth", "NO3_plus_NO2", "QF_NO3_NO2", "NO2", "QF_NO2"]);
batsno3.Date = datetime(batsno3.yyyymmdd, "ConvertFrom", "yyyymmdd");
batsno3 = batsno3(year(batsno3.Date)>=2000 & year(batsno3.Date)<2010, :);
batsno3 = batsno3(batsno3.QF_NO3_NO2==2 & batsno3.QF_NO2==2, :);
batsno3 = [batsno3 rowfun(@minus, batsno3(:,["NO3_plus_NO2", "NO2"]), OutputVariableNames="NO3")];
factor = (1/1000) * 1025;
batsno3.NO3 = factor * batsno3.NO3;
batsno3 = batsno3(batsno3.Depth <= 100, :);
batsno3.Day = day(batsno3.Date, "dayofyear");
batsno3.Nomixo = interp2(1:366, [0; Z], [no3_nomixo(1,:); no3_nomixo], batsno3.Day, batsno3.Depth, "linear");
batsno3.Static = interp2(1:366, [0; Z], [no3_static(1,:); no3_static], batsno3.Day, batsno3.Depth, "linear");

nomixo_corr = corrcoef(batsno3.NO3, batsno3.Nomixo);
static_corr = corrcoef(batsno3.NO3, batsno3.Static);
no3_skill = [
    height(batsno3)
    nomixo_corr(1,2)
    static_corr(1,2)
    mean(batsno3.Nomixo - batsno3.NO3)
    mean(batsno3.Static - batsno3.NO3)
    sqrt(mean((batsno3.Nomixo - batsno3.NO3).^2))
    sqrt(mean((batsno3.Static - batsno3.NO3).^2))
];
no3_skill



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PHOSPHATE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

factor = 1000;
po4_nomixo = smoothdata2(repmat(final_nomixo2_po4_raw, [1 3]), "movmean", {1, w});
po4_nomixo = factor * po4_nomixo(:, 367:(367+365));
po4_static = smoothdata2(repmat(final_static2_po4_raw, [1 3]), "movmean", {1, w});
po4_static = factor * po4_static(:, 367:(367+365));

batspo4 = readtable('bats/batsbottles.csv');
batspo4 = batspo4(:, ["yyyymmdd", "Depth", "PO4", "QF_PO4"]);
batspo4.Date = datetime(batspo4.yyyymmdd, "ConvertFrom", "yyyymmdd");
batspo4 = batspo4(year(batspo4.Date)>=2000 & year(batspo4.Date)<2010, :);
batspo4 = batspo4(batspo4.QF_PO4==2, :);
factor = (1/1000) * 1025;
batspo4.PO4 = factor * batspo4.PO4;
batspo4 = batspo4(batspo4.Depth <= 100, :);
batspo4.Day = day(batspo4.Date, "dayofyear");
batspo4.Nomixo = interp2(1:366, [0; Z], [po4_nomixo(1,:); po4_nomixo], batspo4.Day, batspo4.Depth, "linear");
batspo4.Static = interp2(1:366, [0; Z], [po4_static(1,:); po4_static], batspo4.Day, batspo4.Depth, "linear");

nomixo_corr = corrcoef(batspo4.PO4, batspo4.Nomixo);
static_corr = corrcoef(batspo4.PO4, batspo4.Static);
po4_skill = [
    height(batspo4)
    nomixo_corr(1,2)
    static_corr(1,2)
    mean(batspo4.Nomixo - batspo4.PO4)
    mean(batspo4.Static - batspo4.PO4)
    sqrt(mean((batspo4.Nomixo - batspo4.PO4).^2))
    sqrt(mean((batspo4.Static - batspo4.PO4).^2))
];
po4_skill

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


% l = legend(["", "Observed", "No Mixo.", "Static Mixo."]);
% l.Layout.Tile = "south";