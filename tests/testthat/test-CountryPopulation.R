test_that("CountryPopulation throws an error for invalid country names", {
  expect_error(CountryPopulation("NotACountry"))
  expect_error(CountryPopulation("Atlantis"))
})
