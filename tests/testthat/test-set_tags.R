test_that("tests for set_tags()", {
  x <- make_linelist(cars, date_onset = "dist")

  # Check error messages
  msg <- "Must inherit from class 'linelist', but has class 'data.frame'."
  expect_error(set_tags(cars), msg)

  msg <- "Use only tags listed in `tags_names()`, or set `allow_extra = TRUE`"
  expect_error(set_tags(x, toto = 1), msg, fixed = TRUE)

  msg <- "Must be element of set {'speed','dist'}, but is"
  expect_error(set_tags(x, outcome = "toto"), msg, fixed = TRUE)


  # Check functionality
  expect_identical(x, set_tags(x))
  x <- set_tags(x, date_reporting = "speed")
  expect_identical(tags(x)$date_reporting, "speed")
  expect_identical(tags(x)$date_onset, "dist")

  x <- set_tags(x, id = "speed", date_outcome = "dist")
  y <- set_tags(x, !!!list(id = "speed", date_outcome = "dist"))
  expect_identical(x, y)
})

test_that("set_tags() drops non-default tags set to NULL", {
  x <- make_linelist(cars, date_onset = "dist")
  y <- set_tags(x, extra = "speed", allow_extra = TRUE)

  # The extra tag is removed, with or without `allow_extra`
  expect_identical(set_tags(y, extra = NULL), x)
  expect_identical(set_tags(y, extra = NULL, allow_extra = TRUE), x)
  expect_no_error(validate_tags(set_tags(y, extra = NULL)))

  # Other extra tags are kept
  z <- set_tags(y, other = "dist", allow_extra = TRUE)
  z <- set_tags(z, extra = NULL)
  expect_identical(tags(z), list(date_onset = "dist", other = "dist"))

  # Default tags set to NULL are still stored
  z <- set_tags(y, date_onset = NULL)
  expect_named(tags(z, show_null = TRUE), c(tags_names(), "extra"))
})
