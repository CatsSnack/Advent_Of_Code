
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
      #matrix i1, j
      for (i1 in 1:row) {
        #matrix i1, j1
        for (j1 in 1:col) {
          #look for # in degree corner
          if (thismatrix[i1, j1] == "#" && (i != i1 || j != j1)) {
            #degree row
            dr <- i - i1
            #degree column
            dc <- j - j1
            #rotate
            i2 <- i - dc
            j2 <- j + dr
            i3 <- i1 - dc
            j3 <- j1 + dr
            #test if out of bounds for 2
            if (i2 >= 1 && i2 <= row && j2 >= 1 && j2 <= col) {
              #test if out of bounds for 3
              if (i3 >= 1 && i3 <= row && j3 >= 1 && j3 <= col) {
                #look for # in rest of corners
                if (thismatrix[i2, j2] == "#" && thismatrix[i3, j3] == "#") {
                  #found the square
                  square <- square + 1
                }
              }
            }
          }
        }
      }
    }
  }
}

print(square / 4)
