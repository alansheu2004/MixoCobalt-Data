no3 = reshape(mean(final_nomixo2_sfc_no3lim_lgp(2:3, 2:3, :), [1 2]), [12 1]);
nh4 = reshape(mean(final_nomixo2_sfc_nh4lim_lgp(2:3, 2:3, :), [1 2]), [12 1]);
po4 = reshape(mean(final_nomixo2_sfc_po4lim_lgp(2:3, 2:3, :), [1 2]), [12 1]);
fe  = reshape(mean(final_nomixo2_sfc_def_fe_lgp(2:3, 2:3, :), [1 2]), [12 1]);

plot([no3 nh4 po4 fe]);
legend("NO_3", "NH_4", "PO_4", "Fe")