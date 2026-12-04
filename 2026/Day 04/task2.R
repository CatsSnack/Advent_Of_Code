newlines <- readLines("./2026/Day 04/task1.txt")

#merge lines into barcode
barcode <- paste0(gsub("[[:space:]]", "", newlines), collapse = "")
#splits barcode into chars
chars <- strsplit(barcode, "")[[1]]
#gets length of chars
n <- length(chars)

fixlength <- 0

#for tries in 1:barcode
for (k in seq_len(n)) {
  #validates
  valid <- TRUE

  #check if k is in range of n
  if (k < n) {
    #a has the chars from 1 to barcode - index
    a <- chars[seq_len(n - k)]

    #b has the chars from index + 1 to barcode
    b <- chars[(k + 1):n]

    #check vectors for conflict
    if (any(a != "?" & b != "?" & a != b)) {
      valid <- FALSE
    }
  }

  if (valid) {
    fixlength <- k
    break
  }
}

print(fixlength)
