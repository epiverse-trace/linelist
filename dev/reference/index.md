# Package index

## Package Overview

- [`linelist-package`](https://epiverse-trace.github.io/linelist/dev/reference/linelist-package.md)
  [`linelist`](https://epiverse-trace.github.io/linelist/dev/reference/linelist-package.md)
  : Base Tools for Storing and Handling Case Line Lists

## Make and Validate `linelist`

- [`make_linelist()`](https://epiverse-trace.github.io/linelist/dev/reference/make_linelist.md)
  : Create a linelist from a data.frame
- [`validate_linelist()`](https://epiverse-trace.github.io/linelist/dev/reference/validate_linelist.md)
  : Checks the content of a linelist object
- [`validate_types()`](https://epiverse-trace.github.io/linelist/dev/reference/validate_types.md)
  : Check tagged variables are the right class

## S3 Methods for `linelist` Objects

- [`` `names<-`( ``*`<linelist>`*`)`](https://epiverse-trace.github.io/linelist/dev/reference/names-set-.linelist.md)
  : Rename columns of a linelist
- [`print(`*`<linelist>`*`)`](https://epiverse-trace.github.io/linelist/dev/reference/print.linelist.md)
  : Printing method for linelist objects
- [`` `[`( ``*`<linelist>`*`)`](https://epiverse-trace.github.io/linelist/dev/reference/sub_linelist.md)
  [`` `[<-`( ``*`<linelist>`*`)`](https://epiverse-trace.github.io/linelist/dev/reference/sub_linelist.md)
  [`` `[[<-`( ``*`<linelist>`*`)`](https://epiverse-trace.github.io/linelist/dev/reference/sub_linelist.md)
  [`` `$<-`( ``*`<linelist>`*`)`](https://epiverse-trace.github.io/linelist/dev/reference/sub_linelist.md)
  : Subsetting of linelist objects

## Manipulate `linelist` Tags

- [`has_tag()`](https://epiverse-trace.github.io/linelist/dev/reference/has_tag.md)
  :

  A selector function to use in tidyverse functions

- [`lost_tags_action()`](https://epiverse-trace.github.io/linelist/dev/reference/lost_tags_action.md)
  [`get_lost_tags_action()`](https://epiverse-trace.github.io/linelist/dev/reference/lost_tags_action.md)
  : Check and set behaviour for lost tags

- [`set_tags()`](https://epiverse-trace.github.io/linelist/dev/reference/set_tags.md)
  : Changes tags of a linelist object

- [`tags()`](https://epiverse-trace.github.io/linelist/dev/reference/tags.md)
  : Get the list of tags in a linelist

- [`tags_defaults()`](https://epiverse-trace.github.io/linelist/dev/reference/tags_defaults.md)
  : Generate default tags for a linelist

- [`tags_df()`](https://epiverse-trace.github.io/linelist/dev/reference/tags_df.md)
  : Extract a data.frame of all tagged variables

- [`tags_names()`](https://epiverse-trace.github.io/linelist/dev/reference/tags_names.md)
  : Get the list of tag names used in linelist

- [`tags_types()`](https://epiverse-trace.github.io/linelist/dev/reference/tags_types.md)
  : List acceptable variable types for tags

- [`validate_tags()`](https://epiverse-trace.github.io/linelist/dev/reference/validate_tags.md)
  : Checks the tags of a linelist object

## Deprecated Functions
