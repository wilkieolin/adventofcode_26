using Base.Enums
import Base.:-

@enum Waypoint r=1 o=2 y=3 g=4 b=5 v=6
strmap = Dict{Char, Waypoint}('r' => r, 'o' => o, 'y' => y, 'g' => g, 'b' => b, 'v' => v)

start_char = r
-(x::Waypoint, y::Waypoint) = x == y ? v : Waypoint(mod(Int(x) - Int(y), 6))
get_distances(s) = accumulate((x, y) -> (y, Int(y - x[1])), s, init=(start_char, 0))
total_distance(s) = sum(getindex.(get_distances(s), 2))

#prog="vrvbvg"
prog = readlines("day2_input.txt")[1]
sequence = [strmap[x] for x in prog]
println("Normal distance: ", total_distance(sequence))

reorder_map = Dict{Waypoint, Int}(start_char => 6, start_char - r => 5, start_char - o => 4, start_char - y => 3, start_char - g => 2, start_char - b => 1)
longest_order = sortperm([reorder_map[x] for x in sequence], rev=true)
longest_sequence = sequence[longest_order]
println("Longest distance: ", total_distance(longest_sequence))