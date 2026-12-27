% octave tests/run_tests.m
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'src'));
function check(ok, name)
  if ~ok, error('FAIL: %s', name); end
  printf('ok  %s\n', name);
end
function r = fails(fn)
  r = false;
  try, fn(); catch, r = true; end
end
check(abs(simpson(@(x) x.^3, 0, 2, 2) - 4) < 1e-12, 'Simpson is exact for cubics');
check(fails(@() simpson(@exp, 0, 1, 3)), 'Simpson rejects odd n');
check(abs(bisection(@(x) x.^2 - 2, 0, 2, 1e-12) - sqrt(2)) < 1e-9, 'bisection finds sqrt(2)');
check(fails(@() bisection(@(x) x.^2 + 1, -1, 1, 1e-8)), 'bisection rejects no sign change');
check(abs(newton(@(x) x.^2 - 2, 1, 1e-12) - sqrt(2)) < 1e-9, 'Newton finds sqrt(2)');
check(abs(central_difference(@sin, 0.5, 1e-5) - cos(0.5)) < 1e-9, 'central difference');
y = euler_method(@(t, y) 2 * t * 0 + 3, linspace(0, 1, 11), 1);
check(abs(y(end) - 4) < 1e-12, 'Euler is exact for a constant slope');
A = [2 0; 0 6]; b = [1; -4];
[x, F, it, path] = steepest_descent(A, b, [-3; -2], 200, 1e-10);
check(norm(x - A \ b) < 1e-8, 'steepest descent matches direct solve');
check(it < 200, 'steepest descent stops once converged');
check(isequal(path(1, :), [-3 -2]) && rows(path) == it + 1, 'path starts at x0');
[~, ~, it2] = steepest_descent(A, b, [-3; -2], 3, 0);
check(it2 == 3, 'iteration limit is respected');
check(strcmp(vector_dependence([0; 1], [1; 0]), 'orthogonal'), 'orthogonal vectors with zero entries');
check(strcmp(vector_dependence([1; 2], [2; 4]), 'dependent'), 'parallel vectors');
check(strcmp(vector_dependence([1; 1], [0; 0]), 'dependent (zero vector)'), 'zero vector');
[~, ~, gap] = poisson_times(10);
check(gap < 1e-9, 'sparse and full answers agree');
[r3, ~] = bisection(@(x) x - 1, 3, 0, 1e-10);
check(abs(r3 - 1) < 1e-9, 'bisection accepts a reversed interval');
check(strcmp(vector_dependence([1; 0], [1; 1e-5]), 'independent'), 'nearly parallel is not dependent');
[~, loose] = newton(@(x) x.^2 - 2, 1, 1e-2);
[xt, tight] = newton(@(x) x.^2 - 2, 1, 1e-12);
check(loose < tight && abs(xt^2 - 2) <= 1e-12, 'Newton stops on the tolerance given');
[~, ~, gap] = poisson_times(6);
check(isscalar(gap), 'Poisson timing solves for one vector');
ord = @(err) mean(log2(err(1:end-1) ./ err(2:end)));
ns = [32 64 128 256];
o = ord(arrayfun(@(n) abs(simpson(@exp, 0, 1, n) - (exp(1) - 1)), ns));
check(abs(o - 4) < 0.05, 'Simpson is fourth order on exp');
o = ord(arrayfun(@(h) abs(central_difference(@sin, 1, h) - cos(1)), 2 ./ ns));
check(abs(o - 2) < 0.05, 'central difference is second order');
o = ord(arrayfun(@(n) abs(euler_method(@(t, y) t - y, linspace(0, 2, n + 1), 1)(end) - (2 * exp(-2) + 1)), ns));
check(abs(o - 1) < 0.05, 'Euler is first order');
s = sqrt(pi / 2);
o = ord(arrayfun(@(n) abs(simpson(@(x) sin(sqrt(x)), 0, pi / 2, n) - 2 * (sin(s) - s * cos(s))), ns));
check(abs(o - 1.5) < 0.05, 'Simpson drops to order 1.5 on sin(sqrt(x))');
printf('All tests passed\n');
