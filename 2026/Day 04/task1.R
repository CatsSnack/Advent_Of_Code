
lines <- readLines("./2026/Day 04/task1.txt")
fixlength <- 0

for (line in lines) {
  #number of chars in line
  n <- nchar(line)
  #split string into chars
  chars <- strsplit(line, "")[[1]]
  #for k in 1:n
  for (k in seq_len(n)) {
    #repeats value to fix k times
    fix <- rep("", k)
    #validates loop
    valid <- TRUE
    #for i in 1:n
    for (i in seq_len(n)) {
      #ignores "?"
      if (chars[i] == "?") {
        #continues the loop
        next
      }
      #gets pos for (modulo works from 0) + 1
      pos <- ((i - 1) %% k) + 1

      #check if empty
      if (fix[pos] == "") {
        #inputs char into fix
        fix[pos] <- chars[i]

        #checks if its the correct color
      } else if (fix[pos] != chars[i]) {
        #unvalidates it
        valid <- FALSE
        break
      }
    }

    #if validated
    if (valid) {
      #adds how many colors it needed
      fixlength <- fixlength + k
      break
    }
  }
}

print(fixlength)
