close all hidden;
clear;
expname1 = "hottest2";
read_output(expname1);
expname2 = "hottestdynamic2";
read_output(expname2);
expname3 = "ipaeqfullyear2";
read_output(expname3)
z = eval(expname1 + "_zl");

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PRIMARY PRODUCTION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

hot = importdata('hot/pp.txt');

hottime = hot.textdata(:, [5 6]);
hottime = cellfun(@(x){x(2:5)}, hottime);
hottime = cell2mat(hottime);
hottime = 60*str2num(hottime(:,5:6)) + str2num(hottime(:,7:8)) - 60*str2num(hottime(:,1:2)) - str2num(hottime(:,3:4));

hotpp = mean(hot.data(:, 6:8), 2);
hotdepth = hot.data(:,1);

hotpp = [hotpp hottime hotdepth];
hotpp = hotpp(hotpp(:,1) ~= -9, :);
hotpp(:,1) = hotpp(:,1) ./ hotpp(:,2);
hotpp(:,1) = hotpp(:,1) * (1/1000) * (1/12.011) * (1/60);

cobaltpp = eval(expname1 + "_pp_raw");
cobaltpp = mean(cobaltpp, 2);

cobaltdynpp = eval(expname2 + "_pp_raw");
cobaltdynpp = mean(cobaltdynpp, 2);

figure;
ax = axes;
semilogy(cobaltpp, z, 'LineWidth', 1);
hold on;
semilogy(cobaltdynpp, z, 'LineWidth', 1);
scatter(hotpp(:,1), hotpp(:,3));
hold off;
legend("Cobalt", "Cobalt (Dynamic)", "HOT");
title("Primary Production");
ylabel("Depth (m)");
xlabel("Primary Production (mgC/m^3/day)");
set(ax ,'ydir','reverse');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% NITRATE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

lat = 23;
lon = 5;

no3fac = (1/10^6) * 1023.6;
woano3 = ncread("woa/nitrate.nc", "n_mn");
woano3 = permute(woano3(lon,lat,:), [3 1 2]);
woano3 = woano3 * no3fac;

woano3_se = ncread("woa/nitrate.nc", "n_se");
woano3_se = permute(woano3_se(lon,lat,:), [3 1 2]);
woano3_se = woano3_se * no3fac;

woano3_depth = ncread("woa/nitrate.nc", "depth");

cobaltno3 = eval(expname1 + "_no3_raw");
cobaltno3 = mean(cobaltno3, 2);

cobaltdynno3 = eval(expname2 + "_no3_raw");
cobaltdynno3 = mean(cobaltdynno3, 2);

cobaltbatsno3 = eval(expname3 + "_no3_raw");
cobaltbatsno3 = mean(cobaltbatsno3, 2);

figure;
ax = axes;
loglog(cobaltno3, z, 'LineWidth', 1);
hold on;
loglog(cobaltdynno3, z, 'LineWidth', 1);
loglog(cobaltbatsno3, z, 'LineWidth', 1);
scatter(woano3, woano3_depth);
errorbar(woano3, woano3_depth, 2*woano3_se, "horizontal");
hold off;
legend("Cobalt", "Cobalt (Dynamic)", "Cobalt (BATS)", "HOT");
title("Nitrate");
ylabel("Depth (m)");
xlabel("Nitrate (mol N/m^3)");
set(ax ,'ydir','reverse');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PHOSPHATE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

lat = 23;
lon = 5;

po4fac = (1/10^6) * 1023.6;
woapo4 = ncread("woa/phosphate.nc", "p_mn");
woapo4 = permute(woapo4(lon,lat,:), [3 1 2]);
woapo4 = woapo4 * po4fac;

woapo4_se = ncread("woa/phosphate.nc", "p_se");
woapo4_se = permute(woapo4_se(lon,lat,:), [3 1 2]);
woapo4_se = woapo4_se * po4fac;

woapo4_depth = ncread("woa/phosphate.nc", "depth");

cobaltpo4 = eval(expname1 + "_po4_raw");
cobaltpo4 = mean(cobaltpo4, 2);

cobaltdynpo4 = eval(expname2 + "_po4_raw");
cobaltdynpo4 = mean(cobaltdynpo4, 2);

figure;
ax = axes;
loglog(cobaltpo4, z, 'LineWidth', 1);
hold on;
loglog(cobaltdynpo4, z, 'LineWidth', 1);
scatter(woapo4, woapo4_depth);
errorbar(woapo4, woapo4_depth, 2*woapo4_se, "horizontal");
hold off;
legend("Cobalt", "Cobalt (Dynamic)", "HOT");
title("Phosphate");
ylabel("Depth (m)");
xlabel("Phosphate (mol N/m^3)");
set(ax ,'ydir','reverse');


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ZOOPLANKTON
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

zoofac = 0.001 * 0.4 * (1/12.011) * 1 * (16/106);
hotzoo = importdata('hot/zoo.txt');

hotdw = hotzoo(:, 7);
hotdepth = hotzoo(:,5);

hotzoo = [hotdw hotdepth];
hotzoo = hotzoo(hotzoo(:,1) ~= -9, :);
hotzoo(:,1) = hotzoo(:,1) * zoofac;

cobaltzoo = eval(expname1 + "_nmdz");
cobaltzoo = mean(cobaltzoo, 2);

cobaltdynzoo = eval(expname2 + "_nmdz");
cobaltdynzoo = mean(cobaltdynzoo, 2);

figure;
ax = axes;
semilogy(cobaltzoo, z, 'LineWidth', 1);
hold on;
semilogy(cobaltdynzoo, z, 'LineWidth', 1);
scatter(hotzoo(:,1), hotzoo(:,2));
hold off;
legend("Cobalt", "Cobalt (Dynamic)", "HOT");
title("Zooplankton Biomass (mol N/m^3)");
ylabel("Depth (m)");
xlabel("Zooplankton Biomass (mol N/m^3)");
set(ax ,'ydir','reverse');


