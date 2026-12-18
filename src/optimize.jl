using LinearAlgebra
using Libdl:dlopen, dlsym
using Printf
using Ipopt
using StringViews, Mmap

function optimizeIpopt(bio, selVar, λ; lbval::Float64 = 1e-6, ϵ::Float64=5e-5)
    m = 0 
    f = logLikelihood(bio, selVar)
    nVar = length(selVar)
    ∇f! = (x, y) -> getg!(bio, selVar)(y,x)
    μ₀ = [λ; ones(nVar)]
    μₗ = [lbval*ones(3); -Inf*ones(nVar)];
    μᵤ = Inf*[ones(3) ; ones(nVar)];
    H! = hessian_log_ipopt(bio, selVar)
    n = size(μ₀, 1)
    prob = Ipopt.CreateIpoptProblem(
      n, μₗ, μᵤ, m, Float64[], Float64[], 0, n*(n+1)÷2,
      f, (x,g)->nothing, ∇f!, (args...)->nothing, H!)
	prob.x = μ₀
    # set options
    Ipopt.AddIpoptStrOption(prob, "sb", "yes") 
    Ipopt.AddIpoptIntOption(prob, "print_level", 0) 
    Ipopt.AddIpoptNumOption(prob, "tol", ϵ) 
    Ipopt.OpenIpoptOutputFile(prob, "tempo.txt", 5)
    # launch the solver
    solvestat = Ipopt.IpoptSolve(prob)
    # parse the figures into the resul file
    # use a trick found here https://discourse.julialang.org/t/something-like-grep-q-string-filename-in-julia/106959/4
    it = 0
    nsim = 0
    open("tempo.txt", "r") do io
      s = StringView(mmap(io))
      v = match(r"Number of Iterations....:\s+(\d+)", s)
      it = isnothing(v) ? 0 : parse(Int64, v[1])
      v = match(r"Number of objective function evaluations\s+=\s+(\d+)", s) 
      nsim = isnothing(v) ? 0 : parse(Int64, v[1])
    end
    run(`rm tempo.txt`)
    gout = zeros(length(μ₀))
    ∇f!(prob.x, gout)
    return prob.obj_val, prob.x, gout, nsim, it
end 
