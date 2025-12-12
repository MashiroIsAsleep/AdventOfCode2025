using JuMP, HiGHS

function solve_line(line::AbstractString)
    lb = findfirst(==('{'), line); rb = findlast(==('}'), line)
    b = isempty(line[lb+1:rb-1]) ? Int[] : parse.(Int, split(line[lb+1:rb-1], ","))
    n = length(b)

    pre = line[1:lb-1]
    btns = [strip(m.captures[1]) for m in eachmatch(r"\(([^)]*)\)", pre)]
    m = length(btns)

    A = zeros(Int, n, m)
    for (j, t) in enumerate(btns)
        tt = strip(t)
        isempty(tt) && continue
        for x in split(tt, ",")
            k = parse(Int, strip(x)) + 1
            1 <= k <= n && (A[k, j] += 1)
        end
    end

    model = Model(HiGHS.Optimizer)
    set_silent(model)
    @variable(model, x[1:m] >= 0, Int)
    for i in 1:n
        @constraint(model, sum(A[i, j] * x[j] for j in 1:m) == b[i])
    end
    @objective(model, Min, sum(x))
    optimize!(model)
    return Int(round(objective_value(model)))
end

function main()
    tot = 0
    for line in eachline("input.txt")
        s = strip(line)
        isempty(s) && continue
        tot += solve_line(s)
    end
    println(tot)
end

main()