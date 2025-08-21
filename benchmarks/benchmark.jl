# This script activates the project environment and runs the benchmarks.
# It can be executed from the command line in the project root directory:
# `julia benchmarks/benchmark.jl`

function main()
    using Pkg

    # Activate the project environment, which is the parent directory of this script
    project_dir = joinpath(@__DIR__, "..")
    Pkg.activate(project_dir)
    println("Activated project at: ", realpath(project_dir))

    # Make sure all dependencies are installed
    Pkg.instantiate()

    using SortingSuite
    using BenchmarkTools

    # Use a constant seed for reproducible random data
    using Random
    using Threads
    Random.seed!(314)

    const NTHREADS = Threads.nthreads()
    println("Running benchmarks with $NTHREADS threads.")

    const SUITE = BenchmarkGroup()
    SUITE["rand"] = BenchmarkGroup(["sort", "random"])

    const SAMPLES = 1000
    const DATA = rand(Float64, SAMPLES)

    # Add a baseline comparison against Julia's default sort
    # By using `setup=(d=copy($DATA))`, we ensure that each benchmark trial gets a fresh
    # copy of the data. This is crucial for sorting algorithms that might modify their
    # input (sort in-place), as it prevents one trial from affecting the next.
    # We benchmark against `sort!` to provide a baseline for in-place sorting.
    SUITE["rand"]["Base.sort!"] = @benchmarkable sort!(d) setup=(d=copy($DATA))
    SUITE["rand"]["topological_radix"] = @benchmarkable SortingSuite.topological_radix_sort(d, $NTHREADS) setup=(d=copy($DATA))

    println("\nTuning and running benchmarks...")
    tune!(SUITE)
    # Run the suite, store the results, and then print them.
    # This is a robust pattern that separates execution from display.
    results = run(SUITE)
    println("\nBenchmarking complete.")
    println("\nResults:\n", results)
end

# Execute the main function if the script is run directly
if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
