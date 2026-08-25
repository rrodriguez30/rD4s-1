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
billboard |>
  pivot_longer(
    cols = starts_with("wk"),
    names_to = "week",
    names_prefix = "wk",
    values_to = "rank"
  ) |>
  mutate(week = as.integer(week)) |>
  ggplot(
    aes(
      x = week,
      y = rank,
      group = interaction(artist, track, date.entered)
    )
  ) +
  geom_line(alpha = 0.2) +
  scale_y_reverse() +
  labs(
    title = "Song rankings over time",
    x = "Week",
    y = "Chart rank",
    caption = "Source: tidyr::billboard"
  )
#
#
#
#
