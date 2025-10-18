tracers = ["nsm", "nlg", "ndi", "nsmz", "nmdz", "nlgz", "nbact"];
tracer_names = ["Small Phyto.", "Large Phyto.", "Diazotrophs", "Small Zoo.", "Medium Zoo.", "Large Zoo.", "Bacteria"];
colors = ["#77AC30", "#77AC30", "#77AC30", "#7E2F8E", "#7E2F8E", "#7E2F8E", "#4DBEEE"];
linestyles = ["-", "--", "-.", "-", "--", "-.", "-"];
X = (0:2:10)/10;

surface = 1;

for i = 0:2:10
    read_output("eta" + i + "year2", 1, "data-nondynamic");
end

read_output("nomixoyear2", 1, "data-nondynamic");
relative = 1;

Z = eta0year2_zl;
%Z = diff([0; eps0_zl]);

for j = 1:length(tracers)
    tracer = tracers(j);
    color = colors(j);
    linestyle = linestyles(j);

    Y = [];
    for i = 0:2:10
        y = eval("eta"+i+"year2_"+tracer);

        y = mean(y, 2);
        y = trapz(Z, y);

        if isnan(y)
            y = 0;
        end
        Y = [Y y];
    end

    if relative
        if tracer == "nmx"
            plot(0, 1, 'LineWidth', 1);
        else
            base = eval("eta0year2_"+tracer);
            base = mean(base, 2);
            base = trapz(Z, base);
    
            plot(X, 100*(Y-base)/base, 'LineWidth', 1.5, 'Color', color, 'LineStyle', linestyle);
        end
    else
        plot(X, Y, 'LineWidth', 1);
    end

    hold on;
end

if relative
    yline(0);
    ylabel("% Change in Total Biomass");
%     title("Eta vs. Percent Change in Integrated Biomass");
else
    ylabel("Integrated Biomass (mol N / m^3)");
%     title("Eta vs. Integrated Biomass");
end

xline(0.9, linestyle="--")

xlabel("Mixotroph Energetic Efficiency (\eta)");
legend(tracer_names, "Location", "southwest");
hold off;