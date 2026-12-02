
lines <- readLines("./2026/Day 02/task1.txt")
characters <- unlist(strsplit(lines, split = ""))
order <- list("r", "o", "y", "g", "b", "v", "r", "o", "y", "g", "b", "v")
times <- 0
active <- "r"

if (characters[1] == "r") {
  active <- "o"
  times <- times + 1
}
for (c in characters) {
  i <- match(active, order)

  for (l in (1 + i):length(order)) {
    print(paste("looking for: ", c))
    print(paste("pos: ", l - 1))
    print(paste("active: ", active))
    print(paste("times: ", times))
    print("=-=")

    if (active != c) {
      active <- order[l]
      times <- times + 1
    } else {
      active <- order[l]
      times <- times + 1
      break
    }
  }
}

print(times - 1)
