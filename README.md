# Numerical Methods in MATLAB / GNU Octave

Small solvers for root finding, integration, differential equations,
minimisation and sparse linear systems, with tests that check how accurate
they are. Tested on GNU Octave 8.4. The tests and examples use Octave syntax;
the solvers in `src/` are plain `.m` functions, not yet tried in MATLAB.

## Results

| Method | Error falls like | Textbook |
|---|---|---|
| Simpson's rule, exp(x) | h^4.00 | h^4 |
| Simpson's rule, sin(sqrt(x)) | h^1.50 | slower, the slope is infinite at 0 |
| Central difference | h^2.00 | h^2 |
| Forward Euler | h^1.00 | h^1 |

- Newton's method found the root of cos(x/2) + sin(2x) near 2 in 4 steps; bisection took 32.
- Solving a 3,600-unknown Poisson system: 0.004 s stored sparse, 0.75 s stored
  full, on one test machine. The gap grows with size.

## Run

```
octave tests/run_tests.m
octave examples/run_examples.m
```

## Where this came from

I wrote the first versions as undergraduate MATLAB homework at UMBC; some
started from course templates. In 2026 I rebuilt them with AI help (Claude).
The tests and the accuracy study are new.

Fixed in the rebuild:

- Steepest descent never updated the residual it tested, so it ran to the iteration limit.
- Newton's method used the stopping tolerance as its difference step and ignored it when stopping.
- The vector check could call two non-zero vectors "zero", for example (0,1) and (1,0).
- The Poisson timing built a square matrix of right-hand sides instead of one vector.
- Bisection did not check that the interval held a sign change.

## Limits

These are teaching-size methods. For real work use `fzero`, `integral`,
`ode45` and `pcg`. Timings depend on the machine.
