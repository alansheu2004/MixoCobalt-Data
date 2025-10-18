function out = combine_years(exp, tracer)
    out = [eval(exp + "1_" + tracer) eval(exp + "2_" + tracer)];
end