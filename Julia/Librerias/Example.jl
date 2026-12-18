#============================================================================

Example.jl — the example codex's library
(Translation of Ejemplo.jl, in the Spanish example codex: keep them in step.)

The codex's libraries are in this folder and are loaded with `include` (from a
page, without a path; from an exercise script, with the relative path):

    include("Example.jl")
    sum_up_to(10)
    arithmetic_mean([2.0, 4.0, 9.0])

Each function carries its docstring: the first indented line is the signature.
The pages' pop-up help comes from there (task «Regenerate the tooltip help
index»).

============================================================================#

"""
    sum_up_to(n) -> Int

The sum of the first `n` natural numbers, adding them one by one (and not with
the formula n(n+1)/2: that way the algorithm can be seen).
"""
function sum_up_to(n)
    total = 0
    for i in 1:n
        total += i
    end
    return total
end

"""
    arithmetic_mean(xs) -> Float64

The arithmetic mean of the numbers `xs`: their sum divided by how many there are.
"""
function arithmetic_mean(xs)
    total = 0.0
    for x in xs
        total += x
    end
    return total / length(xs)
end
