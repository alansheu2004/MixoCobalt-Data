if(xlog)
    diag_hot_plot = semilogx(NaN, '--', "LineWidth", 1, "Color", "red");
    hold on;
    mixo_hot_plot = semilogx(NaN, '-', "LineWidth", 1, "Color", "red");
    diag_bats_plot = semilogx(NaN, '--', "LineWidth", 1, "Color", "blue");
    mixo_bats_plot = semilogx(NaN, '-', "LineWidth", 1, "Color", "blue");
    hold off;
else
    diag_hot_plot = plot(NaN, '--', "LineWidth", 1, "Color", "red");
    hold on;
    mixo_hot_plot = plot(NaN, '-', "LineWidth", 1, "Color", "red");
    diag_bats_plot = plot(NaN, '--', "LineWidth", 1, "Color", "blue");
    mixo_bats_plot = plot(NaN, '-', "LineWidth", 1, "Color", "blue");
    hold off;
end

min_val = min([ ...
    reshape(diag_hot, 1, []) ...
    reshape(mixo_hot, 1, []) ...
    reshape(diag_bats, 1, []) ...
    reshape(mixo_bats, 1, []) ...
    ], [], "all");
max_val = max([ ...
    reshape(diag_hot, 1, []) ...
    reshape(mixo_hot, 1, []) ...
    reshape(diag_bats, 1, []) ...
    reshape(mixo_bats, 1, []) ...
    ], [], "all");
xlim([min_val max_val]);
ylim([0 500]);
set(gca ,'ydir','reverse');
xlabel(name);
ylabel("Depth (m)");
title("Day 0");
l = legend("Liu et al. (HOT)", "Eta = 0 (HOT)", "Liu et al. (BATS)", "Eta = 0 (BATS)");
l.Location = l_pos;
for i = 1:size(bats_temp_salt_no3_raw, 2)
%     pause(0.02)
    set(diag_hot_plot, 'XData', diag_hot(:, ceil(i/time_scale)), 'YData', HOT_z_l);
    set(mixo_hot_plot, 'XData', mixo_hot(:,i), 'YData', hot_temp_salt1_zl);
    set(diag_bats_plot, 'XData', diag_bats(:, ceil(i/time_scale)), 'YData', BATS_z_l);
    set(mixo_bats_plot, 'XData', mixo_bats(:,i), 'YData', bats_temp_salt1_zl);
    title("Day " + i);
    drawnow;

    frame = getframe(1);
    im = frame2im(frame);
    [imind,cm] = rgb2ind(im,256);
    if i == 1
      imwrite(imind, cm , "images/" + file_name + ".gif", 'gif', 'Loopcount', 1, "DelayTime", 0.05);
    else
      imwrite(imind, cm, "images/" + file_name + ".gif", 'gif', 'WriteMode', 'append', "DelayTime", 0.05);
    end
end

