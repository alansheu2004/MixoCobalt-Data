years = "BATS_salt_restore_year" + (1:3);

for year = years
    read_output(year);
    read_output(year, 1, "data", "20040101.ocean_daily.nc");
end


green = [119 172 48]/255;
orange = [217 83 25]/255;

tracers = ["no3_raw", "nsm", "ndi", "nsmz", "thetao", "so"];
tracer_names = ["Nitrate", "Small Phyto", "Diazotroph", "Small Zoo.", "Temperature", "Salinity"];

t = tiledlayout("flow", "TileSpacing", "compact");
    
% assignin("caller", years + "_jprod_nmx", eval(years + "_jprod_nmx_auto") + eval(years + "_jprod_nmx_hetero"));
% for year = years
%     assignin("caller", year + "_prod_diff", (eval(year + "_jprod_nmx_auto_spec") - eval(year + "_jprod_nmx_hetero_spec")) ./ eval(year + "_nmx"));
% end

% title(t,'Biomass over a Year (mol N / m^3)');
% xlabel(t, 'Time (days)');
% ylabel(t, 'Depth (m)');

Z = eval(years(1) + "_zl");

for num = 1:length(tracers)
    tracer = tracers(num);
    tracer_name = tracer_names(num);
    nexttile;
    try
        data = [];
        for year = years
            data = [ data eval(year + "_" + tracer) ];
        end
        plot_tracer_daily(data(1:30,:), Z(1:30,:));
    catch
%         plot_tracer_daily(0, Z);
    end

    x = 0;
    for year = years
        x = x + size(eval(year + "_nsm"), 2);
        xline(x, "--");
    end

%     colormap([linspace(orange(1),1,50)' linspace(orange(2),1,50)' linspace(orange(3),1,50)'; ...
%         linspace(1,green(1),50)' linspace(1,green(2),50)' linspace(1,green(3),50)']);
%     colormap([linspace(1,0,50)' linspace(1,0.5,50)' linspace(1,0.2,50)'])

    title(tracer_name)
end
