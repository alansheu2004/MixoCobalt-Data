expname = "dynamicpsi01year2";
expname_static = "psirange00year2";
expname_nomixo = "bats_longrun2";
read_output(expname);
read_output(expname_static);
read_output(expname_nomixo);

ylims = [0 100];
xlims = [1e-6 1e-4];

Z = eval(expname + "_zl");

zi = [];
for zl = Z'
    zi = [zi; 2*(zl-sum(zi))];
end

tracer_name = "po4_raw";

tracer = eval(expname + "_" + tracer_name);
tracer_static = eval(expname_static + "_" + tracer_name);
tracer_nomixo = eval(expname_nomixo + "_" + tracer_name);

t = tiledlayout(2, 2, "TileSpacing","compact");
ylabel(t, "Depth (m)");
xlabel(t, "Phosphate");

% Averaged Over Year
% nexttile;
% semilogy(mean(mx, 2), Z, "LineWidth", lw, "Color", blue);
% hold on;
% semilogy(mean(phyto, 2), Z, "LineWidth", lw, "Color", green);
% semilogy(mean(zoo, 2), Z, "LineWidth", lw, "Color", orange);
% semilogy(mean(phyto_nomixo, 2), Z, '--', "LineWidth", lw, "Color", green);
% semilogy(mean(zoo_nomixo, 2), Z, '--', "LineWidth", lw, "Color", orange);
% hold off;
% xline(0);
% set(gca ,'ydir','reverse');
% title("Averaged Over a Year");

% Spring
spring = 61:152;
nexttile;
loglog(mean(tracer(:,spring), 2), Z);
hold on;
loglog(mean(tracer_static(:,spring), 2), Z);
loglog(mean(tracer_nomixo(:,spring), 2), Z);
hold off;
xline(0);
set(gca ,'ydir','reverse');
ylim(ylims)
% xlim(xlims)
title("Spring");

% Spring
summer = 153:244;
nexttile;
loglog(mean(tracer(:,summer), 2), Z);
hold on;
loglog(mean(tracer_static(:,summer), 2), Z);
loglog(mean(tracer_nomixo(:,summer), 2), Z);
hold off;
hold off;
xline(0);
set(gca ,'ydir','reverse');
ylim(ylims)
% xlim(xlims)
title("Summer");

% Spring
fall = 245:335;
nexttile;
loglog(mean(tracer(:,fall), 2), Z);
hold on;
loglog(mean(tracer_static(:,fall), 2), Z);
loglog(mean(tracer_nomixo(:,fall), 2), Z);
hold off;
xline(0);
set(gca ,'ydir','reverse');
ylim(ylims)
% xlim(xlims)
title("Fall");

% Spring
winter = [336:366 1:60];
nexttile;
loglog(mean(tracer(:,winter), 2), Z);
hold on;
loglog(mean(tracer_static(:,winter), 2), Z);
loglog(mean(tracer_nomixo(:,winter), 2), Z);
hold off
xline(0);
set(gca ,'ydir','reverse');
ylim(ylims)
% xlim(xlims)
title("Winter");

l = legend(["Dynamic Mixotroph", "Static Mixotroph", "No Mixotroph"], "location", "eastoutside");
l.Layout.Tile = 'east';