# Likely questions

**Why does Simpson's rule drop from order 4 to 1.5 on sin(sqrt(x))?**
The order-4 result needs a bounded fourth derivative. Near 0 the function acts
like sqrt(x), whose derivatives blow up, so the first interval dominates the
error and it falls like h^1.5.

**Newton or bisection?** Newton is much faster near a root but can diverge.
Bisection is slow and, for a continuous function, always converges once the
sign changes.

**Why is the sparse solve faster?** The Poisson matrix has about five non-zeros
per row. Sparse storage skips the zeros in memory and in elimination.

**When does steepest descent struggle?** When the matrix is badly conditioned:
it zig-zags. Conjugate gradient helps a lot.

**Why is Euler only first order?** Each step is off by about h^2 and there are
about 1/h steps.
