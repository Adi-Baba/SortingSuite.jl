# SortingSuite.jl

[![CI](https://github.com/Adi-Baba/SortingSuite.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/Adi-Baba/SortingSuite.jl/actions/workflows/CI.yml)

`SortingSuite.jl` is a Julia package for exploring and benchmarking various sorting algorithms.

## Overview

This package currently provides a placeholder for a multi-threaded topological radix sort algorithm. It serves as a foundation for developing and comparing high-performance sorting routines in Julia.

## Installation

You can install this package directly from GitHub. Enter the `pkg` mode in the Julia REPL by pressing `]` and run:

```julia
pkg> add https://github.com/Adi-Baba/SortingSuite.jl
```

## Usage

Here is a basic example of how to use the sorting function:

```julia
using SortingSuite

data = rand(1000)
# Sort the data using the number of available threads
SortingSuite.topological_radix_sort!(data, Threads.nthreads())

# Verify the array is sorted
@assert issorted(data)
```
