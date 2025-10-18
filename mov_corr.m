function out = mov_corr(X, Y, window)

assert(length(X) == length(Y))
n = length(X);
assert(window <= n)

X2 = [X(:); X(:); X(:)];
Y2 = [Y(:); Y(:); Y(:)];

w = floor((window-1)/2);
out = zeros(1, n);

for i = 1:n
    C = corr(X2(n+i-w:n+i+w), Y2(n+i-w:n+i+w));
    out(i) = C;
end