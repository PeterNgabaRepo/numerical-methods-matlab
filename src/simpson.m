function I = simpson(f, a, b, n)
% Composite Simpson's rule on n equal intervals (n must be even).
% f must work element by element on a vector.
  if n < 2 || mod(n, 2) ~= 0
    error('simpson: n must be a positive even number');
  end
  h = (b - a) / n;
  y = f(linspace(a, b, n + 1));
  I = (h / 3) * (y(1) + y(end) + 4 * sum(y(2:2:n)) + 2 * sum(y(3:2:n)));
end
