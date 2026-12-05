newlines <- readLines("./2026/Day 05/task1.txt")

buttons <- unlist(strsplit(
  paste(newlines, collapse = " "),
  "[[:space:]]+"
))
buttons <- buttons[nzchar(buttons)]


magicbutton <- function(num, button) {
  button <- substr(button, 2, nchar(button) - 1)

  if (grepl("^[0-9]+$", button)) { # add
    if (num == 0) {
      result <- as.numeric(button)
    } else {
      result <- as.numeric(paste0(num, button))
    }

  } else if (startsWith(button, "*")) { # multiply
    a <- as.numeric(substr(button, 2, nchar(button)))
    result <- num * a

  } else if (startsWith(button, "/")) { # divide
    a <- as.numeric(substr(button, 2, nchar(button)))
    result <- floor(num / a)

  } else if (grepl("^[0-9]+->[0-9]+$", button)) { # replace
    pat <- strsplit(button, "->", fixed = TRUE)[[1]]
    result <- as.numeric(gsub(
      pat[1], pat[2], as.character(num), fixed = TRUE
    ))

  } else if (button == "oct") { # octal
    a <- num
    result <- 0

    if (a != 0) {
      digits <- ""
      while (a > 0) {
        digits <- paste0(a %% 8, digits)
        a <- floor(a / 8)
      }
      result <- as.numeric(digits)
    }

  } else if (button == "bksp") { # backspace
    num_string <- as.character(num)

    if (nchar(num_string) == 1) {
      result <- 0
    } else {
      last_pos <- nchar(num_string) - 1
      result <- as.numeric(substr(num_string, 1, last_pos))
    }

  } else {
    stop(paste("Unknown button:", button))
  }
  if (result > 9999) {
    return(num)
  }

  return(result)
}
visited <- rep(FALSE, 10000)
queue <- integer(10000)

queue[1] <- 0
visited[1] <- TRUE

head <- 1
tail <- 1

while (head <= tail) {
  num <- queue[head]
  head <- head + 1

  for (button in buttons) {
    result <- magicbutton(num, button)
    index <- result + 1

    if (!visited[index]) {
      visited[index] <- TRUE
      tail <- tail + 1
      queue[tail] <- result
    }
  }
}

answer <- sum(which(visited) - 1)
cat("Reachable numbers:", sum(visited), "\n")
cat("Sum:", sum(which(visited) - 1), "\n")
