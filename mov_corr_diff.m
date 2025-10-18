function out = mov_corr_diff(X, Y, window)

assert(length(X) == length(Y))
n = length(X);
assert(window <= n)

X2 = diff([X(:); X(1)]);
Y2 = diff([Y(:); Y(1)]);

X2 = [X2(:); X2(:); X2(:)];
Y2 = [Y2(:); Y2(:); Y2(:)];

w = floor((window-1)/2);
out = zeros(1, n);

for i = 1:n
    C = corr(X2(n+i-w:n+i+w), Y2(n+i-w:n+i+w));
    out(i) = C;
end