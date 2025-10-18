clear;
expname1 = "dynamicpsi01year2";
read_output(expname1);
expname2 = "bats_longrun2";
read_output(expname2);
z = eval(expname1 + "_zl");

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PRIMARY PRODUCTION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Primary Production
% t = 'Primary Production (mgC/m^3/day)';
% diagfile = 'bats/bats_primary_production_pro.txt';
% x = [-5 25];
% tracer = "pp_raw";
% factor = 12.011 * 1000 * 60 * 60 * 24;
% cols = [13 22];

% Bacterial Production
t = 'Bacterial Production (mgC/m^3/day)"';
diagfile = 'bats/bats_bacteria_production_pro.txt';
x = [-1 6];
tracer = "jprod_nbact";
factor = (106/16) * 12.011 * 1000 * 60 * 60 * 24;
cols = [6 11];

% Zooplankton Biomass
% t = 'Primary Production (mg C m^{-3} day^{-1})';
% diagfile = 'bats/bats_primary_production_pro.txt';
% x = [-5 25];
% tracer = "pp_raw";
% factor = 12.011 * 1000 * 60 * 60 * 24;

tl = tiledlayout(1, 4, "TileSpacing", "compact");
title(tl, t);

j=0;
for months={[3 4 5], [6 7 8], [9 10 11], [12 1 2]}
    bats = readmatrix(diagfile);
    batsyear = floor(bats(:,2) / 10000);
    batsmonth = floor(mod(bats(:,2) / 100, 100));

    bats = bats(batsyear >= 2000 & batsyear < 2010 & ismember(batsmonth, months{1}), :);
    bats = bats(:, cols);

    bats = bats(all(bats(:,:) >= 0,2),:);
    bats(:, 1) = round(bats(:, 1)/2, -1) * 2;

    depths = 0:20:140;
    means = zeros(1, length(depths));
    sems = zeros(1, length(depths));
    for i = 1:length(depths)
        depth = depths(i);
        values = bats(bats(:,1) == depth, 2);
        means(i) = mean(values);
        sems(i) = std(values)/sqrt(length(values));
        stds(i) = std(values);
    end

    
    cobalt = reordermonths(eval(expname1 + "_" + tracer));
    cobalt = mean(cobalt(:, (90*j)+1:(90*(j+1))+1), 2);
    cobalt = cobalt * factor;
    
    cobaltnomixo = reordermonths(eval(expname2 + "_" + tracer));
    cobaltnomixo = mean(cobaltnomixo(:, (90*j)+1:(90*(j+1))+1), 2);
    cobaltnomixo = cobaltnomixo * factor;
    
    ax = nexttile;
    xline(0);
    hold on;
    scatter(bats(:,2), bats(:,1) + 1*randn(length(bats), 1), 5, "filled", 'MarkerFaceAlpha', 0.5);
    errorbar(means, depths, 2*stds, 'horizontal', 'LineWidth', 1)
    plot(cobalt, z, 'LineWidth', 1.5);
    plot(cobaltnomixo, z, 'LineWidth', 1, 'LineStyle','--');
    hold off;
    title(month(datetime(2004, months{1}(1), 1), 'shortname') + " - " + month(datetime(2004, months{1}(2), 1), 'shortname'));
    ylabel("Depth (m)");
    set(ax ,'ydir','reverse');
    ylim([-10 150]);
    xlim(x);

    j = j+1;
end

legend("", "BATS Data", "BATS Data Fitted", "Mixo-COBALT", "COBALT");

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% BACTERIAL PRODUCTION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% batsbact = readmatrix('bats/bats_bacteria_production_pro.txt');
% batsbact = batsbact(matches("" + batsbact(:,2), "20" + digitsPattern(6) ),:);
% batsbact = batsbact(:,[ 6 11 ]);
% batsbact(:,2) = batsbact(:,2) * (1/(10^12)) * (1.63*10^18) * 10 * (1/(10^12)) * 1000 * 24;
% % batsbact = batsbact(all(bats(:,:) >= 0,2),:);
% bactbins = discretize(batsbact(:,1), [0; z]);
% ubactbins = unique(bactbins);
% for i = 1:length(ubactbins)
%     data = batsbact(bactbins==ubactbins(i),2);
%     ubactbins(i,2) = mean(data);
%     ubactbins(i,3) = 2 * std(data) / sqrt(length(data));
% end
% 
% bactfac = (106/16) * 12.011 * 1000 * 60 * 60 * 24;
% 
% zi = [];
% for zl = z'
%     zi = [zi; 2*(zl-sum(zi))];
% end
% 
% cobaltbact = eval(expname1 + "_jprod_nbact");
% cobaltbact = mean(cobaltbact, 2);
% cobaltbact = cobaltbact * bactfac ./ zi;
% 
% cobaltbactnomixo = eval(expname2 + "_jprod_nbact");
% cobaltbactnomixo = mean(cobaltbactnomixo, 2);
% cobaltbactnomixo = cobaltbactnomixo * bactfac ./ zi;
% 
% figure;
% ax = axes;
% semilogy(cobaltbact, z, 'LineWidth', 1);
% hold on;
% semilogy(cobaltbactnomixo, z, 'LineWidth', 1);
% semilogy(ubactbins(:,2), z(ubactbins(:,1)), 'Color', [0.9290 0.6940 0.1250], 'LineWidth', 1);
% scatter(batsbact(:,2), batsbact(:,1), 0.5, [0.9290 0.6940 0.1250]);
% errorbar(ubactbins(:,2), z(ubactbins(:,1)), ubactbins(:,3), "horizontal", 'Color', [0.9290 0.6940 0.1250]);
% hold off;
% legend("Cobalt (With Mixo)", "Cobalt (Without Mixo)", "BATS");
% title("Bacterial Production");
% ylabel("Depth (m)");
% xlabel("Bacterial Production (mgC/m^3/day)");
% set(ax ,'ydir','reverse');
% ylim([0 max(z)]);
% xlim([-0.5 2]);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PRIMARY vs BACTERIAL PRODUCTION
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% [~, row1, row2] = intersect(ubins(:,1), ubactbins(:,1), 'rows');
% uratiobins = [ubins(row1,[1 2]) ubactbins(row2,2)];
% 
% figure;
% ax = axes;
% semilogy( max(cobaltbact ./ cobalt, 0), z);
% xlim([0 1]);
% hold on;
% semilogy(cobaltbactnomixo ./ cobaltnomixo, z);
% semilogy(uratiobins(:,3) ./ uratiobins(:,2), z(uratiobins(:,1)));
% hold off;
% legend("Cobalt (With Mixo)", "Cobalt (Without Mixo)", "BATS");
% title("Ratio of Bacterial to Primary Production");
% ylabel("Depth (m)");
% xlabel("Ratio of Bacterial to Primary Production");
% set(ax ,'ydir','reverse');
% ylim([0 max(z)]);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ZOOPLANKTON BIOMASS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% batszoo = readmatrix('bats/BATS_zooplankton_pro.txt');
% batszoo = batszoo(all(startsWith("" + batszoo(:,2),"20"),2),:);
% batszoo = batszoo(:,[ 11 19 ]);
% batszoo = batszoo(all(batszoo(:,:) >= 0,2),:);
% bins = discretize(batszoo(:,1), [0; z]);
% ubins = unique(bins);
% for i = 1:length(ubins)
%     data = batszoo(bins==ubins(i),2);
%     ubins(i,2) = mean(data);
%     ubins(i,3) = 2 * std(data) / sqrt(length(data));
% end

% https://link.springer.com/article/10.1007/bf00355587#:~:text=Mixed%20zooplankton%20was%20assumed%20to,85%20mg%20C%2Fm3.
% cobaltzoo = eval(expname1 + "_nmdz") + eval(expname1 + "_nlgz");
% cobaltzoo = mean(cobaltzoo(:,266:366), 2);
% cobaltzoo = cumsum(cobaltzoo);
% cobaltzoo = cobaltzoo * (106/6) * 12.011 * 1000 * (100/40);
% 
% cobaltzoonomixo = eval(expname2 + "_nmdz") + eval(expname2 + "_nlgz");
% cobaltzoonomixo = mean(cobaltzoonomixo(:,266:366), 2);
% cobaltzoonomixo = cumsum(cobaltzoonomixo);
% cobaltzoonomixo = cobaltzoonomixo * (106/6) * 12.011 * 1000 * (100/40);
% 
% figure;
% semilogx(z, cobaltzoo);
% hold on;
% semilogx(z, cobaltzoonomixo);
% scatter(batszoo(:,1), batszoo(:,2), 1);
% semilogx(z(ubins(:,1)), ubins(:,2));
% errorbar(z(ubins(:,1)), ubins(:,2), ubins(:,3));
% hold off;
% legend("Cobalt (With Mixo)", "Cobalt (Without Mixo)", "BATS");
% title("Zooplankton Biomass (Cumulative Sum)");