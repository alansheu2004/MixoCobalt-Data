tracers_bio = ["nsm", "nlg", "nmx", "nsmz", "nmdz", "nlgz", "nbact", "ndi"];
tracers_prod = "jprod_" + ["nsmp", "nlgp", "nmx", "nsmz", "nmdz", "nlgz", "nbact", "ndi"];
tracers_bio = ["nmx", "nbact", "nsm", "nsmz"];
tracers_prod = "jprod_" + "nmx";
tracers_prodeff = "jprodeff_" + "nmx";
tracers_comm_struc = "comm_struc";
X = (0:10)/10;
expname = "staticpsi";

times = {61:152, 153:244, 245:335, [336:366 1:60]};
times_labs = ["Spring", "Summer", "Autumn", "Winter"];
T = tiledlayout(1, length(times), "TileSpacing", "compact");

[mld, mld_z] = get_mld("bats_final_year2");

dcm = 28:35;

blue = 	[0, 0.4470, 0.7410];
red = [0.8500, 0.3250, 0.0980];

% for i = 0:length(X) - 1
%     read_output(expname + i + "year2");
%     assignin("caller", expname + i + "year2_jprod_nmx", (eval(expname + i + "year2_jprod_nmx_auto") + eval(expname + i + "year2_jprod_nmx_hetero")) );
% end

Z = eval(expname + "0year2_zl");
zi = width_from_mid(Z);

factor = 60 * 60 * 24 * (1/1025);
for i = 0:length(X) - 1
    assignin("caller", expname + i + "year2_jprodeff_nmx", factor * (eval(expname + i + "year2_jprod_nmx") ./ eval(expname + i + "year2_nmx")) ./ zi );
end

read_output("nomixoyear2", 1, "data-nondynamic");
relative = 0;


count = 0;

% tracers = tracers_bio;
% ylims = [0 2e-7];

% tracers = tracers_prod;
% ylims = [0 6e-9];

tracers = tracers_prodeff;
ylims = [0 1.25];

% tracers = tracers_comm_struc;
% ylims = [0 1];

for j = 1:length(times)
    time = times(j);
    nexttile;
    count = count+1;

    for k = 1:length(tracers)
        tracer = tracers(k);

        Y = [];
        for i = 0:length(X) - 1
            prod = eval(expname+i+"year2_"+tracer);

            prod_sum = 0;
            for t = time{1}
                bio = eval(expname+i+"year2_nmx") .* zi;
                prod_sum = prod_sum + (sum(bio(1:mld_z(t)) .* prod(1:mld_z(t)))) / sum(bio(1:mld_z(t)));
            end

            y = prod_sum / length(times{1});
    
            if isnan(y)
                y = 0;
            end
            Y = [Y y];
        end
  
        plot(X, Y, 'LineWidth', 1.5, "Color", blue);
        grid on;
        [max_y, max_i] = max(Y);
        hold on
        plot([X(max_i) X(max_i)], [0 Y(max_i)], LineStyle="--", Color=blue, LineWidth=1)
        plot(X(max_i), Y(max_i), 'pentagram','MarkerSize', 15, "MarkerFaceColor", blue, "MarkerEdgeColor", "none")

        tracer = tracers(k);

        Y = [];
        for i = 0:length(X) - 1
            prod = eval(expname+i+"year2_"+tracer);
            
            prod_sum = 0;
            for t = time{1}
                bio = eval(expname+i+"year2_nmx") .* zi;
                prod_sum = prod_sum + sum(bio(dcm) .* prod(dcm)) / sum(bio(dcm));
            end

            y = prod_sum / length(times{1});
    
            if isnan(y)
                y = 0;
            end
            Y = [Y y];
        end
        plot(X, Y, 'LineWidth', 1.5, "Color", red);
        grid on;
        [max_y, max_i] = max(Y);
        plot([X(max_i) X(max_i)], [0 Y(max_i)], LineStyle="--", Color=red, LineWidth=1)
        plot(X(max_i), Y(max_i), 'pentagram','MarkerSize', 15, "MarkerFaceColor", red, "MarkerEdgeColor","none")

        plot(-1, -1, 'pentagram','MarkerSize', 15, "MarkerFaceColor", "black", "MarkerEdgeColor","none")
    end

    title(times_labs(count));

    labs = ["a" "b" "c" "d"];
    text(0.03, 1.2, "(" + labs(j) + ")", ...
        HorizontalAlignment="left", VerticalAlignment="top", ...
        FontWeight="bold", FontSize=12)

    if j>1
        set(gca,'YTickLabel',[]);
    end

    hold off;

    ylim(ylims)
    xlim([-0 1])
end

% T.YLabel.String = "Biomass (mol N / m^3)";
% T.YLabel.String = "Community Structure (P/(P+Z))";
% T.YLabel.String = "Productivity (mol N / m^3 / day)";
T.YLabel.String = {"Biomass-Normalized", "Net Productivity (day^{-1})"};
T.XLabel.String = "Static Investment Strategy (\psi)";

legend(["Mixed Layer", "", "", "DCM", "", "", "Maximum"]);