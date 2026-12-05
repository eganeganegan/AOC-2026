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
  input_file <- file.path(dirname(script_file), "AOC_2026_input2.txt")
}

program <- paste(readLines(input_file), collapse = "")
instructions <- strsplit(gsub("[[:space:]]", "", program), "", fixed = TRUE)[[1L]]
colors <- c("r", "o", "y", "g", "b", "v")
targets <- match(instructions, colors)
if (anyNA(targets)) {
  stop("Program contains an unknown waypoint color.", call. = FALSE)
}

if (part_two) {
  # Use every copy of the current color, then pick the closest color behind it
  visit_order <- c(1L, seq.int(length(colors), 2L))
  color_counts <- tabulate(targets, nbins = length(colors))
  targets <- rep(visit_order, times = color_counts[visit_order])
}

deltas <- diff(c(1L, targets))  # Start at red, the first color.
steps <- (deltas - 1L) %% length(colors) + 1L  # A same color move takes a full cycle
cat("Distance: ", sum(steps), "\n", sep = "")
