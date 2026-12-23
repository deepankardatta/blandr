library(blandr)
context("Normality plot check")

test_that("blandr.plot.normality builds density histogram without dot-dot deprecation warning", {
  stats <- blandr.statistics(
    bland.altman.PEFR.1986$WrightFirst,
    bland.altman.PEFR.1986$MiniWrightFirst
  )

  warnings <- character(0)
  plot <- NULL
  built <- withCallingHandlers(
    {
      plot <- blandr.plot.normality(stats)
      ggplot2::ggplot_build(plot)
    },
    warning = function(w) {
      warnings <<- c(warnings, conditionMessage(w))
      invokeRestart("muffleWarning")
    }
  )

  expect_true(inherits(plot, "ggplot"))
  expect_false(any(grepl("dot-dot notation|\\.\\.density\\.\\.|deprecated", warnings, ignore.case = TRUE)))
  expect_equal(length(built$data), 2)
  expect_true(any(built$data[[1]]$y > 0))
})
