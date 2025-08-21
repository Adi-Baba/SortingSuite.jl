using SortingSuite
using Test

@testset "SortingSuite.jl" begin
    @testset "topological_radix_sort!" begin
        arr1 = [0.5, 0.2, 0.8, 0.1, 0.9]
        sorted_arr1 = sort(arr1)
        SortingSuite.topological_radix_sort!(arr1, 1)
        @test arr1 == sorted_arr1

        arr2 = rand(1000)
        sorted_arr2 = sort(arr2)
        SortingSuite.topological_radix_sort!(arr2, Threads.nthreads())
        @test arr2 == sorted_arr2
    end
end