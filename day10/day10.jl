function solve_machine(line::AbstractString)
    m = match(r"\[([.#]+)\]", line)
    pattern = m.captures[1]
    n = length(pattern)

    target = UInt64(0)
    for i in 1:n
        if pattern[i] == '#'
            target ⊻= UInt64(1) << (i-1)
        end
    end

    s2 = split(line, '{'; limit = 2)[1]
    btns = UInt64[]
    for m in eachmatch(r"\(([^)]*)\)", s2)
        idxs = strip(m.captures[1])
        idxs == "" && continue
        mask = UInt64(0)
        for t in split(idxs, ',')
            k = parse(Int, strip(t))
            mask ⊻= (UInt64(1) << k)
        end
        mask != 0 && push!(btns, mask)
    end

    isempty(btns) && return (target == 0 ? 0 : typemax(Int))
    target == 0 && return 0

    seen = Dict{UInt64,Int}()
    q = UInt64[0]
    qd = Int[0]
    seen[0] = 0
    head = 1

    while head <= length(q)
        s = q[head]
        d = qd[head]
        head += 1
        nd = d + 1
        for b in btns
            ns = s ⊻ b
            haskey(seen, ns) && continue
            if ns == target
                return nd
            end
            seen[ns] = nd
            push!(q, ns)
            push!(qd, nd)
        end
    end

    return typemax(Int)
end

function main()
    tot = 0
    for line in eachline("input.txt")
        s = strip(line)
        s == "" && continue
        tot += solve_machine(s)
    end
    println(tot)
end

main()