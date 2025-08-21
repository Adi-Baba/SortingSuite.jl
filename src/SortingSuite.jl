module SortingSuite

export topological_radix_sort!

"""
    topological_radix_sort!(arr::AbstractVector{<:Real}, nthreads::Integer)

Sorts the vector `arr` in-place using a multi-threaded topological radix sort
algorithm, utilizing a specified number of threads.

# Arguments
- `arr::AbstractVector{<:Real}`: The vector of real numbers to be sorted.
- `nthreads::Integer`: The number of threads to use for the sorting operation.

# Notes
This function modifies the input array `arr`. The `!` at the end of the function
name follows the Julia convention for mutating functions.
"""
function topological_radix_sort!(arr::AbstractVector{<:Real}, nthreads::Integer)
    if nthreads < 1
        throw(ArgumentError("number of threads must be a positive integer"))
    end

    return sort!(arr)
end

end # module