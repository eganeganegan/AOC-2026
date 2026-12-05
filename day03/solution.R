args <- commandArgs(trailingOnly = TRUE)
part_two <- identical(head(args, 1L), "--part2")
if (part_two) {
  args <- args[-1L]
}
if (length(args) > 1L) {
  stop("Usage: Rscript solution.R [--part2] [input_file]", call. = FALSE)
}

if (length(args) == 1L) {
  input_file <- args[1L]
} else {
  script_file <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1L])
  input_file <- file.path(dirname(script_file), "AOC_2026_input3.txt")
}

map <- readLines(input_file)
if (length(map) == 0L || any(nchar(map) != nchar(map[1L])) || any(!grepl("^[.#]+$", map))) {
  stop("Input must be a nonempty rectangular grid of '.' and '#'.", call. = FALSE)
}

cells <- unlist(strsplit(map, "", fixed = TRUE), use.names = FALSE)
trees <- matrix(cells == "#", nrow = length(map), byrow = TRUE)

square_count <- 0
for (span in seq_len(min(dim(trees)) - 1L)) {
  top <- seq_len(nrow(trees) - span)
  left <- seq_len(ncol(trees) - span)
  bottom <- top + span
  right <- left + span

  # The edge from the upper corner to the right corner has a positive column
  # offset. A zero row offset gives a grid-aligned square.
  row_offsets <- if (part_two) seq_len(span) - 1L else 0L
  for (row_offset in row_offsets) {
    column_offset <- span - row_offset
    square_count <- square_count + sum(
      trees[top, left + row_offset] & trees[top + row_offset, right] &
        trees[top + column_offset, left] & trees[bottom, left + column_offset]
    )
  }
}

cat("Squares: ", square_count, "\n", sep = "")
