
lines <- readLines("./2026/Day 03/task1.txt")
row <- 0
col <- 0
line <- ""
listc <- list()
square <- 0
#matrix size
for (line in lines) {
  row <- row + 1
}
for (c in unlist(strsplit(line, split = ""))) {
  col <- col + 1
}
#input data to listc
for (line in lines) {
  for (c in unlist(strsplit(line, split = ""))) {
    listc <- append(listc, c)
  }
}
#input data to matrix
thismatrix <- matrix(listc, nrow = row, ncol = col)
#matrix i
for (i in 1:row) {
  #matrix i, j
  for (j in 1:col) {
    #look for # in col
    if (thismatrix[i, j] == "#") {
      #test if out of bounds
      if ((i + 1) > row) break
      #matrix i1, j
      for (i1 in (i + 1):row) {
        #look for # in row
        if (thismatrix[i1, j] == "#") {
          j1 <- j + (i1 - i)
          #test if out of bounds
          if (j1 > col) break
          #look for # in other corners
          if (thismatrix[i, j1] == "#" && thismatrix[i1, j1] == "#") {
            square <- square + 1
          }
        }
      }
    }
  }
}

print(square)
