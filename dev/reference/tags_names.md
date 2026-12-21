# Get the list of tag names used in linelist

This function returns the a `character` of all tag names used to
designate specific variable types in a `linelist`.

## Usage

``` r
tags_names()
```

## Value

The function returns a `character` vector.

## See also

[`tags_defaults()`](https://epiverse-trace.github.io/linelist/dev/reference/tags_defaults.md)
for a `list` of default values of the tags

## Examples

``` r
tags_names()
#>  [1] "id"             "date_onset"     "date_reporting" "date_admission"
#>  [5] "date_discharge" "date_outcome"   "date_death"     "gender"        
#>  [9] "age"            "location"       "occupation"     "hcw"           
#> [13] "outcome"       
```
