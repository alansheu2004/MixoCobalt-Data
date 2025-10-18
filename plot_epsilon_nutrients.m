clear;
X = (0:10)/10;

for i = 0:10
    read_output("eps" + i + "year2");
end

lon = 116;
lat = 122;

woafac = (1/10^6) * 1025;
% umol/kg -> mol/m^3

woano3o = ncread("woa/nitrate1.nc", "n_an");
disp(woano3o(lon,lat,1))
woano3 = woano3o(lon,lat,1) * woafac;

woano3_se = ncread("woa/nitrate1.nc", "n_se");
woano3_se = woano3_se(lon,lat,1) * woafac;

woapo4 = ncread("woa/phosphate1.nc", "p_an");
woapo4 = woapo4(lon,lat,1) * woafac;

woapo4_se = ncread("woa/phosphate1.nc", "p_se");
woapo4_se = woapo4_se(lon,lat,1) * woafac;

no3s = [];
po4s = [];
for i = 0:10
    no3 = eval("eps"+i+"year2_no3_raw");
    no3 = mean(no3, 2);
    no3 = no3(1);
    if isnan(no3)
        no3 = 0;
    end
    no3s = [no3s no3];

    po4 = eval("eps"+i+"year2_po4_raw");
    po4 = mean(po4, 2);
    po4 = po4(1);
    if isnan(po4)
        po4 = 0;
    end
    po4s = [po4s po4];
end

read_output("nomixoyear2");

no3_nomixo = nomixoyear2_no3_raw;
no3_nomixo = mean(no3_nomixo, 2);
no3_nomixo = no3_nomixo(1);

po4_nomixo = nomixoyear2_po4_raw;
po4_nomixo = mean(po4_nomixo, 2);
po4_nomixo = po4_nomixo(1);

figure;
plot(X, no3s);
ylabel("Nitrate Concentration (mol / m^3)");
xlabel("Epsilon");
yline(no3_nomixo, '-', 'No Mixo');
yline(woano3, '-', 'WOA')
yline(woano3 + 2*[-woano3_se woano3_se], '--')

figure;
plot(X, po4s);
ylabel("Phosphate Concentration (mol / m^3)");
xlabel("Epsilon");
yline(po4_nomixo, '-', 'No Mixo');
yline(woapo4, '-', 'WOA')
yline(woapo4 + 2*[-woapo4_se woapo4_se], '--')
