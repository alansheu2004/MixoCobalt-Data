tracers = ["nsm", "nlg", "ndi", "nmx", "nsmz", "nmdz", "nlgz", "nbact"];
tracers = "psi_mx";
tiledlayout("flow", "TileSpacing", "compact");

expname = "dynamicpsi001";
read_output(expname);
Z = eval(expname + "_zl");

for tracer = tracers
    nexttile;
    try
        plot_tracer_daily(eval(expname + "_" + tracer), Z);
    catch
        plot_tracer_daily(0, Z);
    end
    title(tracer);
    colormap([linspace(1,1,50)' linspace(0,1,50)' linspace(0,1,50)'; ...
        linspace(1,0,50)' linspace(1,0,50)' linspace(1,1,50)'])
    clim([0 1])
end