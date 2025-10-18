expname = "final_static2";
read_output(expname);
[mld, mld_z] = get_mld("final_static2");

expname_nomixo = "final_nomixo2";
read_output(expname_nomixo);

ylims = [0 1000];

Z = eval(expname + "_zl");
zi = width_from_mid(Z);

t = tiledlayout(2, 4, "TileSpacing","compact");

jprod_nmx = eval(expname + "_jprod_nmx_auto") + eval(expname + "_jprod_nmx_hetero");

green = "#77AC30";
purple = "#7E2F8E";
yellow = [0.9290, 0.6940, 0.1250];
lw = 1.5;

times = {61:152, 153:244, 245:335, [336:366 1:60]};
time_names = ["Spring", "Summer", "Autumn", "Winter"];

factor = (106/16) * 12.011 * 1000 * 1025;
xlims = [-1 18];
mx           = factor * (eval(expname + "_nmx")        );
phyto        = factor * (eval(expname + "_nsm")        );
zoo          = factor * (eval(expname + "_nsmz")       );
phyto_nomixo = factor * (eval(expname_nomixo + "_nsm") );
zoo_nomixo   = factor * (eval(expname_nomixo + "_nsmz"));

for i = 1:length(times)

    time = times{i};

    nexttile;
    xline(0);
    hold on;
    fill([-10 -10 20 20], [Z(28) Z(35) Z(35) Z(28)], "blue", FaceAlpha=0.15, LineStyle="--", EdgeAlpha=1)
    yline(mean(mld(time)), Color="red", LineWidth=lw, LineStyle=":");
    plot(mean(phyto(:,time), 2), Z, "LineWidth", lw, "Color", green);
    plot(mean(zoo(:,time), 2), Z, "LineWidth", lw, "Color", purple);
    plot(mean(phyto_nomixo(:,time), 2), Z, "LineWidth", lw, "Color", green, "LineStyle", "--");
    plot(mean(zoo_nomixo(:,time), 2), Z, "LineWidth", lw, "Color", purple, "LineStyle", "--");
    plot(mean(mx(:,time), 2), Z, "LineWidth", lw, "Color", yellow);
    hold off;
    set(gca ,'ydir','reverse');
    set(gca,'YScale',"log");
    set(gca, 'XAxisLocation', 'top')
    ylim(ylims)
    xlim(xlims)
    grid on;
    title(time_names{i});

    labs = ["a" "b" "c" "d"];
    text(17.5, 9*10^2, "(" + labs(i) + ")", ...
        HorizontalAlignment="right", VerticalAlignment="bottom", ...
        FontWeight="bold", FontSize=12)

    if i>1
        set(gca,'YTickLabel',[]);
    else
        ylabel({"Depth (m)"});
        xl = xlabel({"Biomass", "(mg C m^{-3})"});
        xl.Position = xl.Position + [-18 1 0];
    end
end

factor = 60 * 60 * 24 * (1/1025);
xlims = [-0.25 1.5];
mx           = factor * (jprod_nmx                            ./ eval(expname + "_nmx")        ) ./ zi;
mx_auto      = factor * (eval(expname + "_jprod_nmx_auto")    ./ eval(expname + "_nmx")        ) ./ zi;
mx_hetero    = factor * (eval(expname + "_jprod_nmx_hetero")  ./ eval(expname + "_nmx")        ) ./ zi;
phyto        = factor * (eval(expname + "_jprod_nsmp")        ./ eval(expname + "_nsm")        ) ./ zi;
zoo          = factor * (eval(expname + "_jprod_nsmz")        ./ eval(expname + "_nsmz")       ) ./ zi;
phyto_nomixo = factor * (eval(expname_nomixo + "_jprod_nsmp") ./ eval(expname_nomixo + "_nsm") ) ./ zi;
zoo_nomixo   = factor * (eval(expname_nomixo + "_jprod_nsmz") ./ eval(expname_nomixo + "_nsmz")) ./ zi;

for i = 1:length(times)

    time = times{i};

    nexttile;
    xline(0);
    hold on;
    fill([-10 -10 20 20], [Z(28) Z(35) Z(35) Z(28)], "blue", FaceAlpha=0.15, LineStyle="--", EdgeAlpha=1)
    yline(mean(mld(time)), Color="red", LineWidth=lw, LineStyle=":");
    plot(mean(phyto(:,time), 2), Z, "LineWidth", lw, "Color", green);
    plot(mean(zoo(:,time), 2), Z, "LineWidth", lw, "Color", purple);
    plot(mean(phyto_nomixo(:,time), 2), Z, "LineWidth", lw, "Color", green, "LineStyle", "--");
    plot(mean(zoo_nomixo(:,time), 2), Z, "LineWidth", lw, "Color", purple, "LineStyle", "--");
    plot(mean(mx(:,time), 2), Z, "LineWidth", lw, "Color", yellow);
    hold off;
    set(gca ,'ydir','reverse');
    set(gca,'YScale',"log");
    set(gca, 'XAxisLocation', 'top')
    ylim(ylims)
    xlim(xlims)
    grid on;

    labs = ["e" "f" "g" "h"];
    text(1.45, 9*10^2, "(" + labs(i) + ")", ...
        HorizontalAlignment="right", VerticalAlignment="bottom", ...
        FontWeight="bold", FontSize=12)

    if i>1
        set(gca,'YTickLabel',[]);
    else
        ylabel({"Depth (m)"});
        xl2 = xlabel({"Per-capita", "Productivity (day^{-1})"});
        % xl2.Position = xl.Position;
    end
end

l = legend(["", "DCM", "Average MLD", "Small Phyto.", "Small Zoo.", "Small Phyto. (No Mixo.)", "Small Zoo. (No Mixo.)", "Mixotroph"], ...
    "location", "eastoutside", NumColumns=2, Orientation="horizontal");
l.Layout.Tile = 'south';
