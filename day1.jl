ids = parse.(Int, readlines("day1_input.txt"))
unique_ids = unique(ids)
num_ids = [sum(id .== ids) for id in unique_ids]
ordering = sortperm(num_ids, rev=true)
ordered_ids = unique_ids[ordering]

most_common = ordered_ids[1:3]
println("Most common: ", most_common)
println("Sum is: ", reduce(*, most_common))

least_common = ordered_ids[end-2:end]
println("Least common: ", least_common)
println("Sum is: ", reduce(*, least_common))