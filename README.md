# Numerical Optimization Algorithms

MATLAB implementations of optimization algorithms from the textbook **"Numerical Optimization Algorithms and Theory" (2nd Edition)** by Li Donghui, Tong Xiaojiao, and Wan Zhong.

## Overview

This repository contains code implementations of classical numerical optimization algorithms, covering line search methods, gradient-based methods, quasi-Newton methods, conjugate gradient methods, and trust-region methods.

## Contents

### Assignment 1 — Line Search Methods
| File | Description |
|------|-------------|
| [`armijo.m`](assignment1_line_search/armijo.m) | Armijo condition for inexact line search |
| [`golden_section.m`](assignment1_line_search/golden_section.m) | Golden section search (0.618 method) for exact line search |
| [`wolfe_powell.m`](assignment1_line_search/wolfe_powell.m) | Wolfe-Powell (strong Wolfe) conditions |

### Assignment 2 — Gradient and Newton Methods
| File | Description |
|------|-------------|
| [`steepest_descent.m`](assignment2_gradient_newton/steepest_descent.m) | Steepest descent method with exact line search |
| [`newton_method.m`](assignment2_gradient_newton/newton_method.m) | Newton's method demonstrating quadratic convergence |
| [`simple_function_approximation.m`](assignment2_gradient_newton/simple_function_approximation.m) | Visualization of simple function approximation |

### Assignment 3 — Quasi-Newton Methods
| File | Description |
|------|-------------|
| [`bfgs.m`](assignment3_quasi_newton/bfgs.m) | BFGS method with curvature condition safeguard |

### Assignment 4 — Conjugate Gradient Methods
| File | Description |
|------|-------------|
| [`nonlinear_conjugate_gradient.m`](assignment4_conjugate_gradient/nonlinear_conjugate_gradient.m) | Nonlinear conjugate gradient with multiple beta formulas (HS, FR, PRP, CD, DY) |

### Assignment 5 — Trust Region Methods
| File | Description |
|------|-------------|
| [`trust_region_main.m`](assignment5_trust_region/trust_region_main.m) | Trust-region framework with dogleg subproblem solver |
| [`solve_subproblem.m`](assignment5_trust_region/solve_subproblem.m) | Dogleg method for the trust-region subproblem |
| [`solve_model.m`](assignment5_trust_region/solve_model.m) | Quadratic model function evaluator |

### Minimum Enclosing Circle (Utility)
| File | Description |
|------|-------------|
| [`mincircle/m`](mincircle/) | Welzl's randomized algorithm for minimum enclosing circle |

## Algorithms Covered

- **Line Search**: Armijo condition, Wolfe-Powell conditions, Golden section search
- **First-Order Methods**: Steepest descent
- **Second-Order Methods**: Newton's method (with quadratic termination)
- **Quasi-Newton**: BFGS with symmetric rank-2 update
- **Conjugate Gradient**: Fletcher-Reeves, Polak-Ribiere-Polyak, Hestenes-Stiefel, Conjugate Descent, Dai-Yuan
- **Trust Region**: Dogleg method, Cauchy point, Newton step interpolation

## Usage

All scripts are written in MATLAB. To run any algorithm, open the respective `.m` file in MATLAB or Octave and execute it. Each script is self-contained with a test function and example initial conditions.

```matlab
% Example: run the BFGS method
>> run('assignment3_quasi_newton/bfgs.m')
```

## Reference

Li Donghui, Tong Xiaojiao, Wan Zhong. *Numerical Optimization Algorithms and Theory* (数值最优化算法与理论), 2nd Edition. Science Press.

## License

MIT License. See also [`mincircle/license.txt`](mincircle/license.txt) for the mincircle component.
