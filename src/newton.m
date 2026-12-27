function [x, it] = newton(f, x, tol)
% Newton's method with a central-difference derivative.
  h = 1e-6;
  for it = 0:100
    if abs(f(x)) <= tol
      return
    end
    x = x - f(x) / central_difference(f, x, h);
  end
  error('newton: no convergence after 100 steps');
end
