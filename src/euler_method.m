function y = euler_method(f, t, y0)
% Forward Euler for y' = f(t, y) on the time points in t.
  y = zeros(size(t));
  y(1) = y0;
  for k = 1:numel(t) - 1
    y(k + 1) = y(k) + (t(k + 1) - t(k)) * f(t(k), y(k));
  end
end
