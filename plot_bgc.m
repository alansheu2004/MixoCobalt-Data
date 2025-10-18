read_output("final_nomixo2")
read_output("final_static2")
read_output("final_med2")

read_output("final_nomixo2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
read_output("final_static2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")
read_output("final_med2", 1, "data", "20040101.ocean_cobalt_fdet_100.nc")

read_output("final_nomixo2", 1, "data", "20040101.ocean_cobalt_sfc.nc")
read_output("final_static2", 1, "data", "20040101.ocean_cobalt_sfc.nc")
read_output("final_med2", 1, "data", "20040101.ocean_cobalt_sfc.nc")

read_output("bgc_nomixo2")
read_output("bgc_static2")
read_output("bgc_med2")

Z = final_med2_zl;
zi = width_from_mid(Z);

t = tiledlayout(3, 2, TileSpacing="compact");

green = [119, 172, 48] / 255;
white = [1, 1, 1];
purple = [126, 47, 142] / 255;
yellow = [0.9290, 0.6940, 0.1250];

% Bacterivory
nexttile;

mxbact_nomixo = mean(trapz(Z, final_nomixo2_jingest_mx_n_bact));
mxbact_static = mean(trapz(Z, final_static2_jingest_mx_n_bact));
mxbact_med = mean(trapz(Z, final_med2_jingest_mx_n_bact));

smzbact_nomixo = mean(trapz(Z, final_nomixo2_jingest_smz_n_bact));
smzbact_static = mean(trapz(Z, final_static2_jingest_smz_n_bact));
smzbact_med = mean(trapz(Z, final_med2_jingest_smz_n_bact));

X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
X = reordercats(X,cellstr(X)');

factor = (106/16) * 12.011 * 1000 * 60 * 60 * 24;
bacts = factor * [
    smzbact_nomixo smzbact_static smzbact_med;
    mxbact_nomixo mxbact_static mxbact_med;
    0 0 0
]';
bacts_total = [mxbact_nomixo+smzbact_nomixo mxbact_static+smzbact_static mxbact_med+smzbact_med];
b = barh(X, bacts, 'stacked');
title("Total Bacterivory (mgC m^{-2} day^{-1})")
set(gca, 'YDir','reverse')
b(2).Labels = [
    ""
    sprintf('  %1.1f%%  ', 100*mxbact_static/(smzbact_static+mxbact_static))
    sprintf('  %1.1f%%  ', 100*mxbact_med/(smzbact_med+mxbact_med))
];
b(3).Labels = [
    ""
    sprintf('  %+1.1f%% ', 100*(bacts_total(2)-bacts_total(1))/bacts_total(1))
    sprintf('  %+1.1f%% ', 100*(bacts_total(3)-bacts_total(1))/bacts_total(1))
];
b(3).LabelLocation = "end-inside";
b(3).LabelLocation = "end-outside";
xlim([0 1000])
b(1).FaceColor = purple;
b(2).FaceColor = yellow;
legend(["Sm. Zoo.", "Mixo."])
set(gca,'XGrid','on','YGrid','off')

text(0.975*max(xlim), 3.75, "(a)", ...
    HorizontalAlignment="right", VerticalAlignment="bottom", ...
    FontWeight="bold", FontSize=12)


% Bacterial Production
nexttile;

bactprod_nomixo = mean(sum(final_nomixo2_jprod_nbact, 1));
bactprod_static = mean(sum(final_static2_jprod_nbact, 1));
bactprod_med = mean(sum(final_med2_jprod_nbact, 1));

X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
X = reordercats(X,cellstr(X)');

factor = (106/16) * 12.011 * 1000 * 60 * 60 * 24;
bactprods = factor * [
    bactprod_nomixo bactprod_static bactprod_med;
]';
b = barh(X, bactprods, 'stacked');
title("Total Bacterial Productivity (mgC m^{-2} day^{-1})")
set(gca, 'YDir','reverse')
b.Labels = [
    ""
    sprintf('  %+1.1f%% ', 100*(bactprods(2)-bactprods(1))/bactprods(1))
    sprintf('  %+1.1f%% ', 100*(bactprods(3)-bactprods(1))/bactprods(1))
];
b.LabelLocation = "end-outside";
xlim([0 200])
set(gca,'XGrid','on','YGrid','off')
yticklabels({""})

text(0.975*max(xlim), 3.75, "(b)", ...
    HorizontalAlignment="right", VerticalAlignment="bottom", ...
    FontWeight="bold", FontSize=12)


% Primary Production
nexttile;

ppmixo_nomixo = mean(trapz(Z, final_nomixo2_ppmixo_raw));
ppmixo_static = mean(trapz(Z, final_static2_ppmixo_raw));
ppmixo_med = mean(trapz(Z, final_med2_ppmixo_raw));

pp_nomixo = mean(trapz(Z, final_nomixo2_pp_raw));
pp_static = mean(trapz(Z, final_static2_pp_raw));
pp_med = mean(trapz(Z, final_med2_pp_raw));

ppnonmixo_nomixo = pp_nomixo - ppmixo_nomixo;
ppnonmixo_static = pp_static - ppmixo_static;
ppnonmixo_med = pp_med - ppmixo_med;

smprod_nomixo = sum(final_nomixo2_jprod_nsmp, "all");
lgprod_nomixo = sum(final_nomixo2_jprod_nlgp, "all");
diprod_nomixo = sum(final_nomixo2_jprod_ndi, "all");
smfrac_nomixo = smprod_nomixo / (smprod_nomixo + lgprod_nomixo + diprod_nomixo);
lgfrac_nomixo = lgprod_nomixo / (smprod_nomixo + lgprod_nomixo + diprod_nomixo);
difrac_nomixo = diprod_nomixo / (smprod_nomixo + lgprod_nomixo + diprod_nomixo);

smprod_static = sum(final_static2_jprod_nsmp, "all");
lgprod_static = sum(final_static2_jprod_nlgp, "all");
diprod_static = sum(final_static2_jprod_ndi, "all");
smfrac_static = smprod_static / (smprod_static + lgprod_static + diprod_static);
lgfrac_static = lgprod_static / (smprod_static + lgprod_static + diprod_static);
difrac_static = diprod_static / (smprod_static + lgprod_static + diprod_static);

smprod_med = sum(final_med2_jprod_nsmp, "all");
lgprod_med = sum(final_med2_jprod_nlgp, "all");
diprod_med = sum(final_med2_jprod_ndi, "all");
smfrac_med = smprod_med / (smprod_med + lgprod_med + diprod_med);
lgfrac_med = lgprod_med / (smprod_med + lgprod_med + diprod_med);
difrac_med = diprod_med / (smprod_med + lgprod_med + diprod_med);

ppsm_nomixo = ppnonmixo_nomixo * smfrac_nomixo;
pplg_nomixo = ppnonmixo_nomixo * lgfrac_nomixo;
ppdi_nomixo = ppnonmixo_nomixo * difrac_nomixo;

ppsm_static = ppnonmixo_static * smfrac_static;
pplg_static = ppnonmixo_static * lgfrac_static;
ppdi_static = ppnonmixo_static * difrac_static;

ppsm_med = ppnonmixo_med * smfrac_med;
pplg_med = ppnonmixo_med * lgfrac_med;
ppdi_med = ppnonmixo_med * difrac_med;

X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
X = reordercats(X,cellstr(X)');

factor = 12.011 * 1000 * 60 * 60 * 24;
pps = factor * [
    ppsm_nomixo ppsm_static ppsm_med;
    pplg_nomixo pplg_static pplg_med;
    % ppdi_nomixo ppdi_static ppdi_med;
    ppmixo_nomixo ppmixo_static ppmixo_med;
    0 0 0
]';
pps_total = factor*[pp_nomixo, pp_static pp_med];
b = barh(X, pps, 'stacked');
title("Total Primary Productivity (mgC m^{-2} day^{-1})")
set(gca, 'YDir','reverse')
b(3).Labels = [
    ""
    sprintf('  %1.1f%%  ', 100*ppmixo_static/pp_static)
    sprintf('  %1.1f%%  ', 100*ppmixo_med/pp_med)
];
b(4).Labels = [
    ""
    sprintf('  %+1.1f%% ', 100*(pps_total(2)-pps_total(1))/pps_total(1))
    sprintf('  %+1.1f%% ', 100*(pps_total(3)-pps_total(1))/pps_total(1))
];
b(4).LabelLocation = "end-outside";
xlim([0 1200])
b(1).FaceColor = green;
b(2).FaceColor = (green + white)/2;
b(3).FaceColor = yellow;
legend(["Sm. Phyto.", "Lg. Phyto", "Mixo."])
set(gca,'XGrid','on','YGrid','off')
% yticklabels({""})

text(0.975*max(xlim), 3.75, "(c)", ...
    HorizontalAlignment="right", VerticalAlignment="bottom", ...
    FontWeight="bold", FontSize=12)

% Carbon Export
nexttile;

export_nomixo = permute(mean(final_nomixo2_epc100(2:3,2:3,:), [1 2]), [3 1 2]);
export_static = permute(mean(final_static2_epc100(2:3,2:3,:), [1 2])    , [3 1 2]);
export_med = permute(mean(final_med2_epc100(2:3,2:3,:), [1 2]), [3 1 2]);

X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
X = reordercats(X,cellstr(X)');
yticklabels({""})

factor = 12.011 * 1000 * 60 * 60 * 24;
exports = factor * [export_nomixo export_static export_med];
exports = mean(exports,1);
b = barh(X, exports);
title("Carbon Export at 100m (mgC m^{-2} day^{-1})")
set(gca, 'YDir','reverse')
b.Labels = [
    ""
    sprintf('  %+1.1f%% ', 100*(exports(2)-exports(1))/exports(1))
    sprintf('  %+1.1f%% ', 100*(exports(3)-exports(1))/exports(1))
];
xlim([0 90])
set(gca,'XGrid','on','YGrid','off')
yticklabels({""})

text(0.975*max(xlim), 3.75, "(d)", ...
    HorizontalAlignment="right", VerticalAlignment="bottom", ...
    FontWeight="bold", FontSize=12)


% DOC Fluxes
nexttile([1 2]);

factor = (106/16) * 12.011 * 1000 * 60 * 60 * 24;

docprod_graz_nomixo = factor * mean(sum( ...
    0.2*bgc_nomixo2_jingest_n_Smz + 0.1*bgc_nomixo2_jingest_n_Mdz + 0.0*bgc_nomixo2_jingest_n_Lgz + 0.2*bgc_nomixo2_jingest_n_Mx, ...
    1));
docprod_exu_nomixo = factor * mean(sum( ...
    bgc_nomixo2_jexuloss_n_Sm + bgc_nomixo2_jexuloss_n_Di + bgc_nomixo2_jexuloss_n_Lg + bgc_nomixo2_jexuloss_n_Mx, ...
    1));
docprod_upt_nomixo = -factor * mean(sum(bgc_nomixo2_juptake_ldon, 1));
docprod_vir_nomixo = factor * mean(sum( ...
    bgc_nomixo2_jvirloss_n_Bact + bgc_nomixo2_jvirloss_n_Sm + bgc_nomixo2_jvirloss_n_Di + bgc_nomixo2_jvirloss_n_Lg + bgc_nomixo2_jvirloss_n_Mx, ...
    1));

docprod_graz_static = factor * mean(sum( ...
    0.2*bgc_static2_jingest_n_Smz + 0.1*bgc_static2_jingest_n_Mdz + 0.0*bgc_static2_jingest_n_Lgz + 0.2*bgc_static2_jingest_n_Mx, ...
    1));
docprod_exu_static = factor * mean(sum( ...
    bgc_static2_jexuloss_n_Sm + bgc_static2_jexuloss_n_Di + bgc_static2_jexuloss_n_Lg + bgc_static2_jexuloss_n_Mx, ...
    1));
docprod_upt_static = -factor * mean(sum(bgc_static2_juptake_ldon, 1));
docprod_vir_static = factor * mean(sum( ...
    bgc_static2_jvirloss_n_Bact + bgc_static2_jvirloss_n_Sm + bgc_static2_jvirloss_n_Di + bgc_static2_jvirloss_n_Lg + bgc_static2_jvirloss_n_Mx, ...
    1));

docprod_graz_med = factor * mean(sum( ...
    0.2*bgc_med2_jingest_n_Smz + 0.1*bgc_med2_jingest_n_Mdz + 0.0*bgc_med2_jingest_n_Lgz + 0.2*bgc_med2_jingest_n_Mx, ...
    1));
docprod_exu_med = factor * mean(sum( ...
    bgc_med2_jexuloss_n_Sm + bgc_med2_jexuloss_n_Di + bgc_med2_jexuloss_n_Lg + bgc_med2_jexuloss_n_Mx, ...
    1));
docprod_upt_med = -factor * mean(sum(bgc_med2_juptake_ldon, 1));
docprod_vir_med = factor * mean(sum( ...
    bgc_med2_jvirloss_n_Bact + bgc_med2_jvirloss_n_Sm + bgc_med2_jvirloss_n_Di + bgc_med2_jvirloss_n_Lg + bgc_med2_jvirloss_n_Mx, ...
    1));


X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
X = reordercats(X,cellstr(X)');

docprods = [
    docprod_upt_nomixo  docprod_upt_static  docprod_upt_med;
    docprod_graz_nomixo docprod_graz_static docprod_graz_med;
    docprod_exu_nomixo  docprod_exu_static  docprod_exu_med;
    docprod_vir_nomixo  docprod_vir_static  docprod_vir_med;
    0 0 0
];
total_docprods = sum(docprods,1);
b = barh(X, docprods, 'stacked');
title("Dissolved Organic Carbon Fluxes (mgC m^{-2} day^{-1})")
set(gca, 'YDir','reverse')
b(1).Labels = [
    ""
    sprintf('  %+1.1f%% ', 100*(docprod_upt_static-docprod_upt_nomixo)/docprod_upt_nomixo)
    sprintf('  %+1.1f%% ', 100*(docprod_upt_med-docprod_upt_nomixo)/docprod_upt_nomixo)
];
b(2).Labels = [
    ""
    sprintf('  %+1.1f%%  ', 100*(docprod_graz_static-docprod_graz_nomixo)/docprod_graz_nomixo)
    sprintf('  %+1.1f%%  ', 100*(docprod_graz_med-docprod_graz_nomixo)/docprod_graz_nomixo)
];
b(3).Labels = [
    ""
    sprintf(' %+1.1f%% ', 100*(docprod_exu_static-docprod_exu_nomixo)/docprod_exu_nomixo)
    sprintf(' %+1.1f%% ', 100*(docprod_exu_med-docprod_exu_nomixo)/docprod_exu_nomixo)
];
b(4).Labels = [
    ""
    sprintf('  %+1.1f%%  ', 100*(docprod_vir_static-docprod_vir_nomixo)/docprod_vir_nomixo)
    sprintf('  %+1.1f%%  ', 100*(docprod_vir_med-docprod_vir_nomixo)/docprod_vir_nomixo)
];
% b(5).Labels = [
%     ""
%     sprintf('  Total: %+1.1f%% ', 100*(total_docprods(2)-total_docprods(1))/total_docprods(1))
%     sprintf('  Total: %+1.1f%% ', 100*(total_docprods(3)-total_docprods(1))/total_docprods(1))
% ];
b(1).LabelLocation = "end-inside";
b(2).LabelLocation = "end-inside";
b(3).LabelLocation = "end-inside";
b(4).LabelLocation = "end-inside";
b(5).LabelLocation = "end-outside";
xlim([-500 700])
legend(["Bact. Uptake", "Grazing", "Exudation", "Viral Lysis"], NumColumns=1)
set(gca,'XGrid','on','YGrid','off')
% yticklabels({""})

text(0.975*max(xlim), 3.75, "(e)", ...
    HorizontalAlignment="right", VerticalAlignment="bottom", ...
    FontWeight="bold", FontSize=12)


% % Dissolved Organic Carbon
% nexttile;
% 
% factor = (106/16) * 1000 * 1025;
% doc_nomixo = factor * (final_nomixo2_sfc_ldon + final_nomixo2_sfc_sldon + final_nomixo2_sfc_srdon);
% doc_static = factor * (final_static2_sfc_ldon + final_static2_sfc_sldon + final_static2_sfc_srdon);
% doc_med = factor * (final_med2_sfc_ldon + final_med2_sfc_sldon + final_med2_sfc_srdon);
% 
% doc_nomixo = permute(mean(doc_nomixo(2:3,2:3,:), [1 2]), [3 1 2]);
% doc_static = permute(mean(doc_static(2:3,2:3,:), [1 2]), [3 1 2]);
% doc_med = permute(mean(doc_med(2:3,2:3,:), [1 2]), [3 1 2]);
% 
% X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
% X = reordercats(X,cellstr(X)');
% 
% docs = [doc_nomixo doc_static doc_med] + 4e-5;
% docs = mean(docs,1);
% b = barh(X, docs);
% title("Surface Dissolved Organic Carbon (mmol C m^{-3})")
% set(gca, 'YDir','reverse')
% b.Labels = [
%     ""
%     sprintf('  %+1.1f%% ', 100*(docs(2)-docs(1))/docs(1))
%     sprintf('  %+1.1f%% ', 100*(docs(3)-docs(1))/docs(1))
% ];
% xlim([0 35])
% set(gca,'XGrid','on','YGrid','off')



% % BactProd/NPP
% nexttile;
% 
% factor = (106/16) * 12.011 * 1000 * 60 * 60 * 24;
% bact_nomixo = factor * mean(sum(final_nomixo2_jprod_nbact, 1));
% bact_static = factor * mean(sum(final_static2_jprod_nbact, 1));
% bact_med = factor * mean(sum(final_med2_jprod_nbact, 1));
% 
% factor = 12.011 * 1000 * 60 * 60 * 24;
% pp_nomixo = factor * mean(trapz(Z, final_nomixo2_pp_raw));
% pp_static = factor * mean(trapz(Z, final_static2_pp_raw));
% pp_med = factor * mean(trapz(Z, final_med2_pp_raw));
% 
% X = categorical(["No Mixo.", "Static Mixo.", "Dynamic Mixo."]);
% X = reordercats(X,cellstr(X)');
% 
% rs = [
%     bact_nomixo/pp_nomixo
%     bact_static/pp_static
%     bact_med/pp_med
% ];
% b = barh(X, rs);
% title("Bact. Prod. / NPP")
% set(gca, 'YDir','reverse')
% b.Labels = [
%     ""
%     sprintf('  %+1.1f%% ', 100*(rs(2)-rs(1))/rs(1))
%     sprintf('  %+1.1f%% ', 100*(rs(3)-rs(1))/rs(1))
% ];
% b.LabelLocation = "end-outside";
% xlim([0 0.3])
% set(gca,'XGrid','on','YGrid','off')