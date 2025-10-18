function [mld, mld_z] = get_mld(expname)

read_output(expname)
read_output(expname, 0, "data", "20040101.ocean_daily.nc");
data = eval(expname + "_MLD_003");
mld = squeeze(mean(data(2:3, 2:3, :), [1 2]));
Z = eval(expname + "_zl");

mld_z = [];

for d = transpose(mld)
    for i = 1:length(Z)
        if Z(i) > d
            mld_z = [mld_z i];
            break
        end
    end
end

end