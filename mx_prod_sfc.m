years = "mixoyear" + (1:3);

lens = [];
heteros = [];
autos = [];

for year = years
    read_output(year);
    
    hetero = eval(year + "_jprod_nmx_hetero");
    hetero = hetero(1,:);
    heteros = [heteros hetero];

    auto = eval(year + "_jprod_nmx_auto");
    auto = auto(1,:);
    autos = [autos auto];

    lens = [lens size(eval(year + "_nmx"), 2)];
end

X = 1:sum(lens);
plot(X, autos, X, heteros);


for x = cumsum(lens)
    xline(x, "--");
end
yline(0);

legend("Autotrophic", "Heterotrophic");
title("Surface Mixotroph Productivity");