X = (0:10)/10;

for i = 0:10
    read_output("eps" + i + "year2");
end

Z = eps0year2_zl;

Y = [];
for i = 0:10
    phyto = eval("eps"+i+"year2_nsm") + eval("eps"+i+"year2_nlg") + eval("eps"+i+"year2_ndi");
    zoo = eval("eps"+i+"year2_nsmz") + eval("eps"+i+"year2_nlgz") + eval("eps"+i+"year2_nmdz");

    phyto = mean(phyto, 2);
    phyto = phyto(1);

    zoo = mean(zoo, 2);
    zoo = zoo(1);

    Y = [Y phyto/zoo];
end

plot(X, Y);
hold on;
ylim([0 1]);
ylabel("Ratio of Phytoplankton to Zoolpankton")
xlabel("Epsilon");
hold off;