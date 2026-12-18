module Desman

# Desmanen komunei buruzko informazioa 😉
export Biotope
include("biotope.jl")

# weibull functions
export weibull_diff, grad_weibull_diff, hessian_weibull_diff
include("weibull.jl")

# product functions
export prod_diff_exclude
include("products.jl")

# Γ related functions
export Γh, ∂ᵤΓh, ∂²ᵤᵤΓh
include("Γ-functions.jl")

# frailty functions
export pdf_frailty, grad_pdf_frailty, hessian_pdf_frailty
include("frailty.jl")

# likelihood related stuff
export logLikelihood, grad_logLikelihood, hessian_logLikelihood, 
       getfg!, getg!, hessian_log_ipopt
include("likelihood.jl")

# optimization algos
export optimizeIpopt
include("optimize.jl")

# Miscellanous
export blanksPad
include("misc.jl")

export datapath 
datapath = joinpath(dirname(pathof(Desman)), "..", "data")  # ☣️ non-relocatable

end # module Desman
