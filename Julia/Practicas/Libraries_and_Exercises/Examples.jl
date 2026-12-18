#=
Examples.jl — exercise script for the chapter «Libraries and exercises»
(Translation of Ejemplos.jl, in the Spanish example codex: keep them in step.)

HOW TO USE IT IN VS CODE
  Open the whole package folder (File → Open Folder), so that VS Code uses the codex's environment.
  Each piece that starts with «##» is a CELL: put the cursor in it and press Shift+Enter to run it.
=#

## Load the library (relative path from this folder)
include("../../Librerias/Example.jl")

## The sum of the first numbers, one by one
sum_up_to(10)

## Check the result with the formula n(n+1)/2
n = 100
sum_up_to(n) == n * (n + 1) ÷ 2

## The mean of the first n numbers is (n + 1) / 2
n = 10
arithmetic_mean(1:n), (n + 1) / 2

## A case where the mean misleads: a very large value drags it along
#= Compare it with the median, once you have written it (the chapter's exercise). =#
arithmetic_mean([1, 2, 3, 100])
