# testthat::test_file("test_a5_q1_basic.R")
library(testthat)

source("a5_q1.R")

test_that("basic f to c v1", {
    object <- convert_f_to_c(32)
    expected <- 0
    expect_equal(object, expected)
})

test_that("basic f to c v2", {
    object <- convert_f_to_others("C", 32)
    expected <- 0
    expect_equal(object, expected)
})

test_that("basic f to c v3", {
    object <- a5_q1("F", "C", 32)
    expected <- 0
    expect_equal(object, expected)
})

# Template. FAIL the test.
# test_that("", {
#     object <- a5_q1(NA, NA, NA)
#     expected <- 0
#     expect_equal(object, expected)
# })
