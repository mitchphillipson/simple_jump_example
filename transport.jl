using JuMP, Ipopt, NamedArrays

canning_plants = [:seattle, :san_diego]
markets = [:new_york, :chicago, :topeka]


capacity = NamedArray([350, 600], (canning_plants,), ("Canning Plants",))
demand = NamedArray([325, 300, 275], (markets,), ("Markets",))
distance = NamedArray([2.5 1.7 1.8; 2.5 1.8 1.4], (canning_plants, markets), ("Canning Plants", "Markets"))

transport_cost = 90/1000 * distance

M = Model(Ipopt.Optimizer)

@variable(M, x[canning_plants, markets] >= 0)

@objective(M, Min, sum(transport_cost[i,j] * x[i,j] for i in canning_plants, j in markets))


@constraints(M, begin
    supply[i = canning_plants], sum(x[i,j] for j in markets) <= capacity[i]
    
    demand[j = markets], sum(x[i,j] for i in canning_plants) >= demand[j]
end)


supply
supply[:seattle]

optimize!(M)

value.(x)

objective_value(M)