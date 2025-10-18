read_output("final_med2")
Z = final_med2_zl;

mx_pp = trapz(Z, final_med2_ppmixo_raw);
nonmx_pp = trapz(Z, final_med2_pp_raw) - mx_pp;
area([nonmx_pp' mx_pp']);

monthnames = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
set(gca,'xtick', 1+30.5*(0:11),'xticklabel',monthnames)
xlim([0, 365]);
ylabel("Primary Production (mol N day^{-1})")
legend({'Mixotroph','Phytoplankton'})