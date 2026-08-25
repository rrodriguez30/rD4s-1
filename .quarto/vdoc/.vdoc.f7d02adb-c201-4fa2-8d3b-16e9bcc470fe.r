#
#
#
#
#
#
#
#| message: false
library(tidyverse)
#
#
#
billboard |>
  select(artist, track, date.entered, wk1:wk4) |>
  print()
#
#
#
wk1_data <- billboard |>
  filter(!is.na(wk1))

ggplot(wk1_data, aes(x = wk1)) +
  geom_histogram(binwidth = 1, boundary = 0.5) +
  labs(
    x = "Week 1 ranking",
    y = "Number of songs",
    subtitle = paste("Number of values used:", nrow(wk1_data))
  )
#
#
#
#
