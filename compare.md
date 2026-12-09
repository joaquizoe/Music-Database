

| Item | Value |
|---|---|
| Songs | 5,000 |
| Ratings | 50,000 |
| Ratings with workout rating ≥ 7 | 40% → 20,000 |
| Each rating references exactly one song | Yes (join on `song_id`) |

Plan 1: Join first, then filter

$$
|\text{Songs}| \times |\text{Ratings}| = 5{,}000 \times 50{,}000 = 2.5 \times 10^{8}
$$

The equi-join on `song_id` matches each rating to exactly one song, so the join output is 50,000 rows. The filter `workout_rating >= 7` then keeps 20,000 of them.

Plan 2: Filter first, then join

1. Apply `σ workout_rating >= 7` to Ratings → **20,000 rows**.
2. Join the 20,000 rows with Songs.

Pairs compared in the join:

$$
20{,}000 \times 5{,}000 = 1 \times 10^{8}
$$

The join output is still 20,000 rows, because each rating matches one song.

Comparison

| Metric | Plan 1 (join → filter) | Plan 2 (filter → join) |
|---|---|---|
| Ratings read | 50,000 | 50,000 |
| Rows entering the join | 50,000 ratings × 5,000 songs | 20,000 ratings × 5,000 songs |
| Pairs compared (nested-loop join) | 2.5 × 10⁸ | 1 × 10⁸ |
| Rows after the rating filter | 20,000 | 20,000 (filter applied earlier) |
| Intermediate result size | 50,000 joined rows | At most 20,000 rows |

Conclusion

Plan 2 is better. Filtering ratings first reduces the input to the join from 50,000 to 20,000 rows, and the nested-loop comparisons drop from 2.5 × 10⁸ to 1 × 10⁸ (2.5× fewer). The final result is the same in both plans.

