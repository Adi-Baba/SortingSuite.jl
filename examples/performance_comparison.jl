using SortingSuite
using Plots
using BenchmarkTools
using Printf

# To run this example, you first need to add Plots to your project environment.
# From the Julia REPL, enter `pkg>` mode by pressing `]` and then run:
# `add Plots`

function performance_comparison()
    # Use powers of 10 for a clear logarithmic scale
    sizes = [10^2, 10^3, 10^4, 10^5, 10^6]
    trs_times = Float64[]
    base_times = Float64[]

    println("Running performance comparison...")

    for n in sizes
        # Generate fresh random data for each size
        data = rand(n)

        # Use BenchmarkTools.@btime for accurate timing.
        # The `$` interpolates `data` into the benchmark expression, which is a
        # best practice. We use `copy(data)` to ensure each run gets fresh data.
        # The `!` in the function name is important!
        trs_trial = @benchmark SortingSuite.topological_radix_sort!(d, Threads.nthreads()) setup=(d=copy($data))
        base_trial = @benchmark sort!(d) setup=(d=copy($data))

        # Get the median time in seconds
        trs_time = median(trs_trial).time / 1e9
        base_time = median(base_trial).time / 1e9

        push!(trs_times, trs_time)
        push!(base_times, base_time)

        @printf "n = %-7d | Topological Radix: %8.3f ms | Base.sort!: %8.3f ms\n" n (trs_time*1000) (base_time*1000)
    end

    # Plot results
    plot(sizes, [trs_times base_times],
         label=["Topological Radix" "Base.sort!"],
         xaxis=:log10, yaxis=:log10, # Use log scales for better visualization
         xlabel="Input Size (n)", ylabel="Time (s, log scale)",
         marker=:circle,
         title="Sorting Algorithm Performance Comparison")
end

# Run if executed directly
if abspath(PROGRAM_FILE) == @__FILE__
    performance_comparison()
end