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
  group_by(artist, track, date.entered) |>
  arrange(week, .by_group = TRUE) |>
  mutate(has_left = cumany(is.na(rank))) |>
  summarise(
    re_entered = any(!is.na(rank) & lag(has_left, default = FALSE)),
    .groups = "drop"
  ) |>
  count(re_entered, name = "songs") |>
  mutate(re_entered = if_else(re_entered, "Yes", "No"))
#
#
#
#
