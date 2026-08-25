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
  filter(!is.na(rank)) |>
  group_by(artist, track, date.entered) |>
  summarise(
    first_rank = rank[which.min(week)],
    best_rank = min(rank),
    first_week_at_best_rank = min(week[rank == min(rank)]),
    total_weeks = n(),
    .groups = "drop"
  ) -> song_summary

notable_songs <- bind_rows(
  song_summary |>
    filter(best_rank == 1) |>
    slice_min(first_week_at_best_rank, n = 1, with_ties = FALSE) |>
    mutate(category = "Fastest to number one"),
  song_summary |>
    filter(best_rank == 1) |>
    slice_max(first_week_at_best_rank, n = 1, with_ties = FALSE) |>
    mutate(category = "Slowest to number one"),
  song_summary |>
    filter(best_rank <= 10) |>
    slice_max(total_weeks, n = 1, with_ties = FALSE) |>
    mutate(category = "Longest top-10 chart run")
) |>
  select(category, artist, track, first_rank, best_rank,
         first_week_at_best_rank, total_weeks)

song_summary
print(notable_songs, width = Inf)
#
#
#
#
