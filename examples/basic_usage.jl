using SortingSuite

# Basic usage examples
println("Sorting Suite Basic Usage Examples")
println("="^50)

# Generate test data
data = generate_test_data(20)
println("Original data: ", data)

# Sort with topological radix sort
trs_sorted = topological_radix_sort(data)
println("\nTopological Radix Sort result: ", trs_sorted)
println("Is sorted: ", issorted(trs_sorted))

# Sort with exact sort
exact_sorted = exact_sort(data)
println("\nExact Sort result: ", exact_sorted)
println("Is sorted: ", issorted(exact_sorted))

# Compare with base sort
base_sorted = sort(data)
println("\nBase Sort result: ", base_sorted)
println("Exact matches base: ", exact_sorted == base_sorted)
println("TRS approximates base: ", trs_sorted ≈ base_sorted)