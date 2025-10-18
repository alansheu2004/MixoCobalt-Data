% INPUTS:
% x = 360x1 longitude vector
% y = 160x1 latitude vector
% tracer = 360x160 values to be plotted
% lat_range = 2-element vector, [south, north]
% lon_range = 2-element vector, [west, east]
% proj = string, projection for plotting (NOTE: I like "behrmann")

clf
axesm("robinson", 'MapLatLimit', [-90 90], 'MapLonLimit', [-180 180], 'Frame', 'on', 'Grid', 'on')
geoshow('landareas.shp','FaceColor','black',"EdgeColor",'black')
plotm(31.667, -64.167, 'Marker','pentagram','MarkerFaceColor','blue', 'MarkerEdgeColor','blue', 'MarkerSize', 12, 'LineStyle','none')
textm(28, -60, "BATS", "FontSize", 14, "Color", "blue")