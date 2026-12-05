
newlines <- readLines("./2026/Day 05/task1.txt")
lines <- strsplit(newlines[1], "[[:space:]]")[[1]]

magicbutton <- function(num, button) {
  #() remove [ ]
  button <- substr(button, 2, nchar(button) - 1)
  #adding a to num
  if (grepl("^[0-9]+$", button)) {
    if (num == 0) {
      return(button)
    } else {
      return(paste0(num, button))
    }
  }
  #multiply num by a
  if (grepl("^\\*[0-9]+$", button)) {
    a <- as.numeric(sub("*", "", button, fixed = TRUE))
    return(as.character(as.numeric(num) * a))
  }
  #divide num by a
  if (grepl("^/[0-9]+$", button)) {
    a <- as.numeric(sub("/", "", button, fixed = TRUE))
    return(as.character(floor(as.numeric(num) / a)))
  }
  #replace a by b
  if (grepl("^[0-9]+->[0-9]+$", button)) {
    parts <- strsplit(button, "->", fixed = TRUE)[[1]]
    result <- gsub(parts[1], parts[2], num, fixed = TRUE)
    return(as.character(as.numeric(result)))
  }
  #octal
  if (button == "oct") {
    a <- as.numeric(num)
    if (a == 0) return("0")
    result <- ""
    while (a > 0) {
      result <- paste0(a %% 8, result)
      a <- floor(a / 8)
    }
    return(result)
  }
  #bksp
  if (button == "bksp") {
    if (nchar(num) == 1) {
      return("0")
    }
    return(substr(num, 1, nchar(num) - 1))
  }
  stop(paste("Unknown button:", button))
}

numlist <- list("0")

for (l1 in lines) {
  num1 <- magicbutton("0", l1)
  numlist <- append(numlist, num1)
  for (l2 in lines) {
    num2 <- magicbutton(num1, l2)
    numlist <- append(numlist, num2)
    for (l3 in lines) {
      num3 <- magicbutton(num2, l3)
      numlist <- append(numlist, num3)
    }
  }
}
numlist <- unique(unlist(numlist))
answer <- sum(as.numeric(numlist))
print(answer)
