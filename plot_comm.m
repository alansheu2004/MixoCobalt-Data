read_output("final_nomixo2")
read_output("final_static2")
read_output("final_med2")

Z = final_med2_zl;

bact_nomixo = mean(trapz(Z, final_nomixo2_nbact));
bact_static = mean(trapz(Z, final_static2_nbact));
bact_med = mean(trapz(Z, final_med2_nbact));

sm_nomixo = mean(trapz(Z, final_nomixo2_nsm));
sm_static = mean(trapz(Z, final_static2_nsm));
sm_med = mean(trapz(Z, final_med2_nsm));

di_nomixo = mean(trapz(Z, final_nomixo2_ndi));
di_static = mean(trapz(Z, final_static2_ndi));
di_med = mean(trapz(Z, final_med2_ndi));

lg_nomixo = mean(trapz(Z, final_nomixo2_nlg));
lg_static = mean(trapz(Z, final_static2_nlg));
lg_med = mean(trapz(Z, final_med2_nlg));

smz_nomixo = mean(trapz(Z, final_nomixo2_nsmz));
smz_static = mean(trapz(Z, final_static2_nsmz));
smz_med = mean(trapz(Z, final_med2_nsmz));

mdz_nomixo = mean(trapz(Z, final_nomixo2_nmdz));
mdz_static = mean(trapz(Z, final_static2_nmdz));
mdz_med = mean(trapz(Z, final_med2_nmdz));

lgz_nomixo = mean(trapz(Z, final_nomixo2_nlgz));
lgz_static = mean(trapz(Z, final_static2_nlgz));
lgz_med = mean(trapz(Z, final_med2_nlgz));

mx_nomixo = mean(trapz(Z, final_nomixo2_nmx));
mx_static = mean(trapz(Z, final_static2_nmx));
mx_med = mean(trapz(Z, final_med2_nmx));

X = categorical(["Bacteria", "Small Phyto.", "Large Phyto.", ...
    "Small Zoo.", "Medium Zoo.", "Large Zoo.", "Mixotroph"]);
X = reordercats(X,cellstr(X)');

factor = (106/16) * 12.011 * 1000 * 1025;
biomass = factor * [
    bact_nomixo sm_nomixo lg_nomixo smz_nomixo mdz_nomixo lgz_nomixo mx_nomixo;
    bact_static sm_static lg_static smz_static mdz_static lgz_static mx_static;
    bact_med sm_med lg_med smz_med mdz_med lgz_med mx_med
];
biomassx = factor * [
    bact_nomixo sm_nomixo lg_nomixo di_nomixo smz_nomixo mdz_nomixo lgz_nomixo mx_nomixo;
    bact_static sm_static lg_static di_static smz_static mdz_static lgz_static mx_static;
    bact_med sm_med lg_med di_med smz_med mdz_med lgz_med mx_med
];
b = barh(X, biomass);
legend(["No Mixotrophs", "Static Mixotroph" "Dynamic Mixotroph"], "Location", "southeast")
xlabel("Average Annual Integrated Biomass (mgC m^{-2})")
set(gca, 'YDir','reverse')
set(gca,'XGrid','on','YGrid','off')
xlim([0 2100])

l = round(100 * (b(2).YData - b(1).YData) ./ b(1).YData, 2);
l2 = [];
for i = l
    if i>0
        l1 = "+" + string(i) + "%";
    else
        l1 = string(i) + "%";
    end
    l2 = [l2 l1];
end
l2(7) = "";
b(2).Labels = l2;

l = round(100 * (b(3).YData - b(1).YData) ./ b(1).YData, 2);
l2 = [];
for i = l
    if i>0
        l1 = "+" + string(i) + "%";
    else
        l1 = string(i) + "%";
    end
    l2 = [l2 l1];
end
l = round(100 * (b(3).YData - b(2).YData) ./ b(2).YData, 2);
l2(7) = "+" + string(l(7)) + "% (from static)";
b(3).Labels = l2;
