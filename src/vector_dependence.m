function label = vector_dependence(x, y)
% Say whether two vectors are linearly dependent, orthogonal or neither.
  tol = 1e-10;
  if norm(x) <= tol || norm(y) <= tol
    label = 'dependent (zero vector)';
    return
  end
  u = x(:) / norm(x);
  v = y(:) / norm(y);
  c = u' * v;
  if norm(v - c * u) <= tol      % sine of the angle between them
    label = 'dependent';
  elseif abs(c) <= tol
    label = 'orthogonal';
  else
    label = 'independent';
  end
end
