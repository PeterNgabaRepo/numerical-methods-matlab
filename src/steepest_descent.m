function [x, F, it, path] = steepest_descent(A, b, x0, itmax, tol)
% Minimise 0.5*x'*A*x - b'*x for symmetric positive definite A.
% path holds the starting point and every step, one point per row.
  x = x0(:);
  b = b(:);
  path = x.';
  it = 0;
  r = b - A * x;              % residual, also the downhill direction
  while norm(r) > tol && it < itmax
    step = (r' * r) / (r' * A * r);
    x = x + step * r;
    r = b - A * x;
    it = it + 1;
    path(end + 1, :) = x.';
  end
  F = 0.5 * x' * A * x - b' * x;
end
