% Run from any folder: octave examples/run_examples.m
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'src'));

printf('\nOrder of accuracy (how fast error falls as the step halves)\n');
ns = [32 64 128 256];
smooth = arrayfun(@(n) abs(simpson(@exp, 0, 1, n) - (e - 1)), ns);
% integral of sin(sqrt(x)) on [0, pi/2], substituting x = u^2
s = sqrt(pi / 2);
exact = 2 * (sin(s) - s * cos(s));
rough = arrayfun(@(n) abs(simpson(@(x) sin(sqrt(x)), 0, pi / 2, n) - exact), ns);
hs = 2 ./ ns;
eul = arrayfun(@(n) abs(euler_method(@(t, y) t - y, linspace(0, 2, n + 1), 1)(end) - (2 * exp(-2) + 1)), ns);
dif = arrayfun(@(h) abs(central_difference(@sin, 1, h) - cos(1)), hs);
order = @(err) mean(log2(err(1:end-1) ./ err(2:end)));
printf('  Simpson, exp(x)         %.2f\n', order(smooth));
printf('  Simpson, sin(sqrt(x))   %.2f\n', order(rough));
printf('  central difference      %.2f\n', order(dif));
printf('  forward Euler           %.2f\n', order(eul));

printf('\nRoot of cos(x/2) + sin(2x) near 2\n');
f = @(x) cos(x / 2) + sin(2 * x);
[xn, in] = newton(f, 2, 1e-10);
[xb, ib] = bisection(f, 1.8, 2.2, 1e-10);
printf('  Newton    %.10f in %d steps\n', xn, in);
printf('  bisection %.10f in %d steps\n', xb, ib);

printf('\nPoisson solve, seconds\n');
for n = [20 40 60]
  [ts, tf] = poisson_times(n);
  printf('  %5d unknowns: sparse %.4f, full %.4f\n', n^2, ts, tf);
end
