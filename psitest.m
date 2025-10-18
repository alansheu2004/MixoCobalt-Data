staticpsitest3_nmx .* staticpsitest3_zl ./ trapz(staticpsitest3_zl, staticpsitest3_nmx)

plot(mean(staticpsitest3_psi_mx,1));
hold on;
plot(mean(staticpsitest3_psi_mx,1) - 2*std(staticpsitest3_psi_mx,1) / sqrt(75));
plot(mean(staticpsitest3_psi_mx,1) + 2*std(staticpsitest3_psi_mx,1) / sqrt(75));
hold off;
