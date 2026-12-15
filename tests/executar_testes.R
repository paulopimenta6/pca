source("R/iniciar.R", local = TRUE)
testthat::test_dir("tests/testthat", env = environment(), reporter = "summary",
                   stop_on_failure = TRUE)
