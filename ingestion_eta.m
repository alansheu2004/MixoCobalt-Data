for eta = (0:5)*2
    read_output("eta"+eta+"year2")
end
Z = eta0year2_zl;

tiledlayout(1, 2);

nexttile;

zoo_ing = [];
mx_ing = [];

for eta = (0:5)*2
    zoo_ing = [zoo_ing mean(trapz(Z, eval("eta"+eta+"year2_jingest_smz_n_bact")))];
    mx_ing =  [mx_ing  mean(trapz(Z, eval("eta"+eta+"year2_jingest_mx_n_bact")))];
end

eta = (0:5)*2/10;
plot(eta, 100 * mx_ing'./(zoo_ing'+mx_ing'));
title({"Percentage of Bacterivory", "by Mixotrophs"})
ylim([0 100])
xlabel("Eta")

nexttile;

pp = [];
ppmx = [];

for eta = (0:5)*2
    pp = [pp mean(trapz(Z, eval("eta"+eta+"year2_pp_raw")))];
    ppmx =  [ppmx mean(trapz(Z, eval("eta"+eta+"year2_ppmixo_raw")))];
end

eta = (0:5)*2/10;
plot(eta, 100 * ppmx'./pp');
title({"Percentage of Primary Production", "by Mixotrophs"})
ylim([0 100])
xlabel("Eta")