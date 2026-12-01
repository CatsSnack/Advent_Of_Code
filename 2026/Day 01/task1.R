
idlist <- character()
tlist <- numeric()

lines <- readLines("./2026/Day 01/task1.txt")

for (line in lines) {
  if (line %in% idlist) {
    i <- match(line, idlist)
    tlist[i] <- tlist[i] + 1
  } else {
    idlist <- c(idlist, line)
    tlist <- c(tlist, 1)
  }
}

top3 <- order(tlist, decreasing = TRUE)[1:3]
print("Most times")
idlist[top3]
tlist[top3]
top3 <- order(tlist, decreasing = FALSE)[1:3]
print("Least times")
idlist[top3]
tlist[top3]
