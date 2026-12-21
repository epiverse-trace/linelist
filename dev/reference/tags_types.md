# List acceptable variable types for tags

This function returns a named list providing the acceptable data types
for the default tags. If no argument is provided, it returns default
values. Otherwise, provided values will be used to define the defaults.

## Usage

``` r
tags_types(..., allow_extra = FALSE)
```

## Arguments

- ...:

  \<[`dynamic-dots`](https://rlang.r-lib.org/reference/dyn-dots.html)\>
  A series of tags provided as `tag_name = "column_name"`, where
  `tag_name` indicates any of the known variables listed in 'Details'
  and values indicate their name in `x`; see details for a list of known
  variable types and their expected content

- allow_extra:

  a `logical` indicating if additional data tags not currently
  recognized by `linelist` should be allowed; if `FALSE`, unknown tags
  will trigger an error

## Value

A named `list`.

## See also

- [`tags_defaults()`](https://epiverse-trace.github.io/linelist/dev/reference/tags_defaults.md)
  for the default tags

- [`validate_types()`](https://epiverse-trace.github.io/linelist/dev/reference/validate_types.md)
  uses `tags_types()` for validating tags

- [`validate_linelist()`](https://epiverse-trace.github.io/linelist/dev/reference/validate_linelist.md)
  uses `tags_types()` for validating tags

## Examples

``` r
# list default values
tags_types()
#> $id
#> [1] "numeric"   "integer"   "character"
#> 
#> $date_onset
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_reporting
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_admission
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_discharge
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_outcome
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_death
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $gender
#> [1] "character" "factor"   
#> 
#> $age
#> [1] "numeric" "integer"
#> 
#> $location
#> [1] "character" "factor"   
#> 
#> $occupation
#> [1] "character" "factor"   
#> 
#> $hcw
#> [1] "logical"   "integer"   "character" "factor"   
#> 
#> $outcome
#> [1] "character" "factor"   
#> 

# change existing values
tags_types(date_onset = "Date") # impose a Date class
#> $id
#> [1] "numeric"   "integer"   "character"
#> 
#> $date_onset
#> [1] "Date"
#> 
#> $date_reporting
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_admission
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_discharge
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_outcome
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_death
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $gender
#> [1] "character" "factor"   
#> 
#> $age
#> [1] "numeric" "integer"
#> 
#> $location
#> [1] "character" "factor"   
#> 
#> $occupation
#> [1] "character" "factor"   
#> 
#> $hcw
#> [1] "logical"   "integer"   "character" "factor"   
#> 
#> $outcome
#> [1] "character" "factor"   
#> 

# add new types e.g. to allow genetic sequences using ape's format
tags_types(sequence = "DNAbin", allow_extra = TRUE)
#> $id
#> [1] "numeric"   "integer"   "character"
#> 
#> $date_onset
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_reporting
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_admission
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_discharge
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_outcome
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $date_death
#> [1] "integer" "numeric" "Date"    "POSIXct" "POSIXlt"
#> 
#> $gender
#> [1] "character" "factor"   
#> 
#> $age
#> [1] "numeric" "integer"
#> 
#> $location
#> [1] "character" "factor"   
#> 
#> $occupation
#> [1] "character" "factor"   
#> 
#> $hcw
#> [1] "logical"   "integer"   "character" "factor"   
#> 
#> $outcome
#> [1] "character" "factor"   
#> 
#> $sequence
#> [1] "DNAbin"
#> 

# without `allow_extra = TRUE`, a tag not listed in tags_names() is an error
# note: tryCatch is only used to avoid a genuine error in the example
tryCatch(tags_types(sequence = "DNAbin"), error = paste)
#> [1] "Error: Unknown variable types: sequence\n  Use only tags listed in `tags_names()`, or set `allow_extra = TRUE`\n"
```
