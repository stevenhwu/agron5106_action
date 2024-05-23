# testthat::test_file("test_a5_q1_ext.R")
library(testthat)

source("a5_q1.R")


test_that("Invalid inputs", {
    expect_error(
        a5_q1("Z", "K", 100)
    )
})

test_that("Invalid inputs", {
    expect_error(
        a5_q1("K", "K", 100)
    )
})

test_that("Check absolute zero", {
    object <- check_absolute_zero("K", 100)
    expected <- TRUE
    expect_equal(object, expected)
})

test_that("Check absolute zero error", {
    expect_error(
        check_absolute_zero("K", -100)
    )
})

# FAIL the test
test_that("Warning absolute zero", {
    expect_warning(a5_q1("K", "F", -100), "less than absolute zero. Extra part that failed this test")
    # expect_warning(a5_q1("K", "F", -100), "less than absolute zero.") # This will pass the test
})
