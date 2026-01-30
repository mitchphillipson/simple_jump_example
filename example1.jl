using JuMP
using Ipopt

M = Model(Ipopt.Optimizer)

@variable(M, x >= 0)
@variable(M, y >= 0)

## The variables could also be defined as:
# @variables(M, begin
#     x >= 0
#     y >= 0
# end)


@objective(M, Max, 3x + 5y)

@constraint(M, 2x + 3y <= 12)
@constraint(M, cons2, -x + y <= 3)

optimize!(M)


value(x)
println("y = $(value(y))") # Fancier way to print
objective_value(M)
value(cons2)
dual(cons2)