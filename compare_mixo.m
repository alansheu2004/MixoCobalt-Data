expnames = ["nomixo", "mixoeta0", "mixo"];
tracers1 = ["nsm", "nlg", "ndi", "nmx"];
tracers2 = ["nsmz", "nmdz", "nlgz", "nbact"];

for expname = expnames
    read_output(expname);
end

figure;
tiledlayout(4, 3, "TileSpacing", "compact");

for tracer = tracers1
    maximum = 0;
    for expname = expnames
        try
            maximum = max(maximum, max(eval(expname + "_" + tracer), [], "all"));
        catch
            % Do nothing
        end
    end

    for expname = expnames
        nexttile;

        try
            plot_tracer_daily(eval(expname + "_" + tracer));
        catch
            plot_tracer_daily(0);
        end

        clim([0 maximum]);

        if tracer == tracers1(1)
            title(expname);
        end

        if expname == expnames(1)
            ylabel(tracer, 'fontweight', 'bold');
        end
    end
end

figure;
tiledlayout(4, 3, "TileSpacing", "compact");

for tracer = tracers2
    maximum = 0;
    for expname = expnames
        try
            maximum = max(maximum, max(eval(expname + "_" + tracer), [], "all"));
        catch
            % Do nothing
        end
    end

    for expname = expnames
        nexttile;
        
        try
            plot_tracer_daily(eval(expname + "_" + tracer));
        catch
            plot_tracer_daily(0);
        end

        clim([0 maximum]);

        if tracer == tracers2(1)
            title(expname);
        end

        if expname == expnames(1)
            ylabel(tracer, 'fontweight', 'bold');
        end
    end
end