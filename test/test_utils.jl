# Additional test utilities can be placed here
function test_edge_cases()
    # Test with empty array
    @test isempty(topological_radix_sort(Float64[]))
    @test isempty(exact_sort(Float64[]))
    
    # Test with single element
    single = [42.0]
    @test topological_radix_sort(single) == single
    @test exact_sort(single) == single
    
    # Test with already sorted array
    sorted = sort(rand(100))
    @test topological_radix_sort(sorted) ≈ sorted
    @test exact_sort(sorted) == sorted
    
    # Test with negative numbers
    negatives = randn(50)
    @test issorted(topological_radix_sort(negatives))
    @test issorted(exact_sort(negatives))
end