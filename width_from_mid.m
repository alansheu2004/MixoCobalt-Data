function widths = width_from_mid(Z)

widths = zeros(length(Z), 1);

zb = 0;
for i = 1:length(Z)
    z = Z(i);
    widths(i) = 2*(z-zb);
    zb = zb + 2*(z-zb);
end

end