tracers_bio = ["nsm", "nlg", "nmx", "nsmz", "nmdz", "nlgz", "nbact", "ndi"];
tracers_prod = "jprod_" + ["nsmp", "nlgp", "nmx", "nsmz", "nmdz", "nlgz", "nbact", "ndi"];
tracers_bio = ["nmx", "nbact", "nsm", "nsmz"];
tracers_prod = "jprod_" + "nmx";
X = (0:10)/10;
expname = "staticpsi";

times = {1:92, 93:184, 185:275, 276:366};
times_labs = ["(A) Spring", "(B) Summer", "(C) Autumn", "(D) Winter"];
depths = {1:24, 34:37};
depths_labs = ["Mixed Layer", "DCM"];
t = tiledlayout(length(depths), length(times), "TileSpacing", "compact");

for i = 0:length(X) - 1
    read_output(expname + i + "year2");
    assignin("caller", expname + i + "year2_jprod_nmx", (eval(expname + i + "year2_jprod_nmx_auto") + eval(expname + i + "year2_jprod_nmx_hetero")) );
%     assignin("caller", expname + i + "year2_comm_struc", ...
%         (eval(expname+i+"year2_nsm")+eval(expname+i+"year2_nlg")+eval(expname+i+"year2_ndi"))./(eval(expname+i+"year2_nsm")+eval(expname+i+"year2_nlg")+eval(expname+i+"year2_ndi")+eval(expname+i+"year2_nsmz")+eval(expname+i+"year2_nmdz")+eval(expname+i+"year2_nlgz")) ...
%     )
    assignin("caller", expname + i + "year2_comm_struc", ...
        (eval(expname+i+"year2_nsm"))./(eval(expname+i+"year2_nsm")+eval(expname+i+"year2_nsmz")) ...
    )
end

read_output("nomixoyear2", 1, "data-nondynamic");
relative = 0;

Z = eval(expname + "0year2_zl");
%Z = diff([0; eps0_zl]);

count = 0;

tracers = tracers_prod;

for depth = depths
for time = times
    nexttile;
    count = count+1;

    for k = 1:length(tracers)
        tracer = tracers(k);

        Y = [];
        for i = 0:length(X) - 1
            prod = eval(expname+i+"year2_"+tracer);
            prod = [prod(:, 61:end) prod(:, 1:60)];
            prod = mean(prod(depth{1},time{1}), 2);
            prod = trapz(Z(depth{1}), prod) ./ range(Z(depth{1}), "all");

            y = prod;
    
            if isnan(y)
                y = 0;
            end
            Y = [Y y];
        end
    
        if relative
            if tracer == "nmx"
                plot(0, 1, 'LineWidth', 1);
            else
                base = eval("nomixoyear2_"+tracer);
                base = mean(base, 2);
                base = trapz(Z, base);
        
                plot(X, 100*(Y-base)/base, 'LineWidth', 1);
            end
        else
            plot(X, Y, 'LineWidth', 1);
        end
    
        hold on;
    end

    if count <= length(times)
        title(times_labs(count));
    end

    if mod(count, length(times)) == 1
        ylabel(depths_labs((count-1)/length(times) + 1));
    end

    hold off;

    ylim([0 3e-9])

    
end
end

% t.YLabel.String = "Biomass (mol N / m^3)";
% t.YLabel.String = "Community Structure (P/(P+Z))";
t.YLabel.String = "Productivity (mol N / m^3 / day)";
t.XLabel.String = "Psi";
legend(tracers);