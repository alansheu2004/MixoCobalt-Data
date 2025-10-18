function read_output(expname, int, path, name)

if (~exist('int','var'))
    int = 1;
end

if (~exist('path','var'))
    path = "data";
end

if (~exist('name','var'))
    name = "20040101.ocean_cobalt_tracers_daily.nc";
end

filename = path + "/" + expname + "/" + name;

finfo = ncinfo(filename);
vars = cell(length(finfo.Variables),1);
for i = 1:length(vars)
    vars(i) = cellstr(finfo.Variables(i).Name);
end

% read in individual variable data
for i = 1:length(vars)
    data = ncread(filename, vars{i});
    if ndims(data) == 4
        if int
            assignin('caller', expname + "_" + vars{i}, permute(mean(data(2:3, 2:3, :, :), [1 2]), [3 4 1 2]));
        else
            assignin('caller', expname + "_" + vars{i}, permute(mean(data, [1 2]), [3 4 1 2]));
        end
    else
        assignin('caller', expname + "_" + vars{i}, data);
    end
end

end