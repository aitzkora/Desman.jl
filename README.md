# Desman

Free Software to reproduce the experiments about the Jon's Ph.D thesis about Desman.

[![Build Status](https://github.com/aitzkora/Desman.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/aitzkora/Desman.jl/actions/workflows/CI.yml?query=branch%3Amain)

# How to use

```julia
using Pkg
Pkg.activate("Desman.jl")
julia> using Desman
julia> include("demo.jl")
| covariates | AIC(x)       | |∇f(x)|  |  #it  |  #sim |
|            | 474.36758685 | 1.25e-05 | 00005 | 00006 |
| 1          | 471.37611241 | 1.52e-05 | 00015 | 00023 |
| 2          | 473.98759597 | 1.26e-05 | 00014 | 00030 |
| 1 2        | 473.19160401 | 2.31e-05 | 00018 | 00029 |
| 3          | 475.99179761 | 1.23e-05 | 00005 | 00006 |
| 1 3        | 473.12798495 | 1.51e-05 | 00015 | 00023 |
| 2 3        | 475.35485495 | 1.22e-05 | 00016 | 00032 |
| 1 2 3      | 474.87595686 | 2.29e-05 | 00016 | 00034 |
| 4          | 476.20435830 | 1.24e-05 | 00006 | 00007 |
| 1 4        | 473.13612443 | 1.54e-05 | 00014 | 00025 |
| 2 4        | 475.35326991 | 1.27e-05 | 00023 | 00040 |
| 1 2 4      | 474.81511076 | 2.29e-05 | 00016 | 00027 |
| 3 4        | 475.71794279 | 8.90e-06 | 00014 | 00020 |
| 1 3 4      | 475.12646401 | 1.63e-05 | 00015 | 00023 |
| 2 3 4      | 477.35326902 | 1.39e-05 | 00038 | 00104 |
| 1 2 3 4    | 475.46901985 | 2.92e-03 | 00074 | 00195 |
| 5          | 474.53985487 | 1.03e-05 | 00012 | 00013 |
| 1 5        | 473.36447793 | 1.58e-05 | 00017 | 00025 |
| 2 5        | 475.92781013 | 1.63e-05 | 00039 | 00088 |
...
```


# Dedication

This works is dedicated to all the Desmans of the Pyrenees.

![Galemys pyrenaicus](./assets/DesmanTxikia.jpg)
