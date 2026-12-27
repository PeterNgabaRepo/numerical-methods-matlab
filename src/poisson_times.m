function [sparse_s, full_s, gap] = poisson_times(n)
% Solve the 2-D Poisson system (n^2 unknowns) stored sparse and then full.
% Returns both times in seconds and the largest difference between answers.
  A = gallery('poisson', n);
  b = ones(n^2, 1);
  B = full(A);
  tic; x = A \ b; sparse_s = toc;
  tic; z = B \ b; full_s = toc;
  gap = max(abs(x - z));
end
