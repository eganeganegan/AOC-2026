args <- commandArgs(trailingOnly = TRUE)
least_common <- identical(head(args, 1L), "--least")
if (least_common) {
  args <- args[-1L]
}
if (length(args) > 1L) {
  stop("Usage: Rscript solution.R [--least] [input_file]", call. = FALSE)
}

input_file <- if (length(args) == 1L) args[1L] else "AOC_2026_input.txt"
ids <- scan(input_file, what = integer(), quiet = TRUE)
id_counts <- table(ids)
if (length(id_counts) < 3L) {
  stop("Input must contain at least three distinct IDs.", call. = FALSE)
}

unique_ids <- as.integer(names(id_counts))
counts <- as.integer(id_counts)
frequency_rank <- if (least_common) counts else -counts
# Break frequency ties by choosing the smaller ID first.
top <- head(order(frequency_rank, unique_ids), 3L)

print(data.frame(ID = unique_ids[top], Count = counts[top]), row.names = FALSE)
cat("Product:", format(prod(unique_ids[top]), scientific = FALSE), "\n")
