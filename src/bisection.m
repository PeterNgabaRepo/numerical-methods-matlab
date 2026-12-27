function [x, it] = bisection(f, a, b, tol)
% Find a root of a continuous f between a and b by halving the interval.
% f(a) and f(b) must differ in sign.
  if a > b
    [a, b] = deal(b, a);
  end
  if sign(f(a)) * sign(f(b)) > 0
    error('bisection: f(a) and f(b) have the same sign');
  end
  for it = 1:1000
    x = (a + b) / 2;
    if abs(f(x)) <= tol || (b - a) / 2 <= eps(x)
      return
    end
    if sign(f(x)) == sign(f(a))
      a = x;
    else
      b = x;
    end
  end
end
