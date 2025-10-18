function plot_tracer_daily(tracer, Z)

[X, Y] = meshgrid(1:size(tracer, 2), Z);

[C,h] = contourf(X, Y, tracer, 50);
set(h, 'LineWidth', 0.1);
set(h, 'LineColor', 'none');
set(gca, 'YScale', 'log');
set(gca, 'YDir', 'reverse');

% imagesc(tracer);
% set(gca, 'YScale', 'log');
% set(gca, 'YDir', 'reverse');

set(gca,'xtick',linspace(X(1),X(end),13))
month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
xticklabels("         " + month)
xtickangle(0)

colorbar;
ylabel("Depth (m)")

end