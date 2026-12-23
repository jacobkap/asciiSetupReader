test_that("the addin stops with a plain message when a package it needs is missing", {
  local_mocked_bindings(is_installed = function(pkg) pkg != "miniUI")
  expect_error(read_ascii_setup_addin(),
               "^The addin needs the miniUI package, which is not installed\\. Install it with:\ninstall\\.packages\\(\"miniUI\"\\)$",
               class = "asciiSetupReader_missing_packages")

  local_mocked_bindings(is_installed = function(pkg) FALSE)
  expect_error(read_ascii_setup_addin(),
               "^The addin needs the shiny, miniUI and rstudioapi packages, which are not installed\\. Install them with:\ninstall\\.packages\\(c\\(\"shiny\", \"miniUI\", \"rstudioapi\"\\)\\)$",
               class = "asciiSetupReader_missing_packages")
})

test_that("the addin's package check passes when its packages are installed", {
  local_mocked_bindings(is_installed = function(pkg) TRUE)
  expect_true(check_addin_packages())
})
