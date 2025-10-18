expname = "dynamicpsi01year2";
read_output(expname)

scatter(dynamicpsi01year2_psi_mx, movvar(dynamicpsi01year2_nbact, 11));
xlabel("Psi")
ylabel("Bacteria Variance")