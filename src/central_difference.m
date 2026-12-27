function d = central_difference(f, x, h)
% Second-order estimate of f'(x). Works element by element on vectors.
  d = (f(x + h) - f(x - h)) / (2 * h);
end
