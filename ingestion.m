read_output("final_med2")
Z = final_med2_zl;

zoo_ing = trapz(Z, final_med2_jingest_smz_n_bact);
mx_ing = trapz(Z, final_med2_jingest_mx_n_bact);
area([mx_ing' zoo_ing']);

monthnames = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)
xlim([0, 365]);
ylabel("Total Predation on Bacteria (mol N day^{-1})")
legend({'Mixotroph', 'Small Zooplankton'})