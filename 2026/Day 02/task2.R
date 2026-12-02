
lines <- readLines("./2026/Day 02/task1.txt")
characters <- unlist(strsplit(lines, split = ""))
order <- list("r", "o", "y", "g", "b", "v", "r", "o", "y", "g", "b", "v")
sort <- list("r", "v", "b", "g", "y", "o")
newcharacters <- list()
times <- 0
active <- "r"

for (s in sort) {
  for (c in characters) {
    if (s == c) {
      newcharacters <- append(newcharacters, c)
    }
  }
}

if (newcharacters[1] == "r") {
  active <- "o"
  times <- times + 1
}
for (c in newcharacters) {
  i <- match(active, order)

  for (l in (1 + i):length(order)) {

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
