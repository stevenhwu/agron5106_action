DEGREE_ARGS <- c("C", "F", "K")
ABSOLUTE_ZERO_C <- -273.15
ABSOLUTE_ZERO_F <- -459.67

convert_f_to_c <- function(temp_f) {
    (temp_f - 32) * 5 / 9
}

convert_c_to_f <- function(temp_c) {
    temp_c * 9 / 5 + 32
}

convert_f_to_others <- function(to_degree, temp_f) {
    if (to_degree == "C") {
        answer <- convert_f_to_c(temp_f)
    } else if (to_degree == "K") {
        answer <- convert_f_to_c(temp_f) - ABSOLUTE_ZERO_C
    }
    answer
}

convert_c_to_others <- function(to_degree, temp_c) {
    if (to_degree == "F") {
        answer <- convert_c_to_f(temp_c)
    } else if (to_degree == "K") {
        answer <- temp_c - ABSOLUTE_ZERO_C
    }
    answer
}

convert_k_to_others <- function(to_degree, temp_k) {
    if (to_degree == "F") {
        answer <- convert_c_to_f(temp_k + ABSOLUTE_ZERO_C)
    } else if (to_degree == "C") {
        answer <- temp_k + ABSOLUTE_ZERO_C
    }
    answer
}

check_absolute_zero <- function(from_degree, temperature) {
    if ((from_degree == "K" && temperature < 0) ||
        (from_degree == "C" && temperature < ABSOLUTE_ZERO_C) ||
        (from_degree == "F" && temperature < ABSOLUTE_ZERO_F)) {
        stop(sprintf("Temperature %.2f %s is less than absolute zero!", temperature, from_degree))
    }
    return(TRUE)
}


a5_q1 <- function(from_degree = DEGREE_ARGS, to_degree = DEGREE_ARGS, temperature) {
    from_degree <- match.arg(from_degree)
    to_degree <- match.arg(to_degree)
    if (from_degree == to_degree) {
        stop(sprintf("from_degree (%s) is equal to_degree (%s)", from_degree, to_degree))
    }
    is_valid <- tryCatch(
        check_absolute_zero(from_degree, temperature),
        error = function(e) {
            warning(e$message)
            return(FALSE)
        }
    )
    if (is_valid == FALSE) {
        return(NA)
    }
    if (from_degree == "F") {
        answer <- convert_f_to_others(to_degree, temperature)
    } else if (from_degree == "C") {
        answer <- convert_c_to_others(to_degree, temperature)
    } else if (from_degree == "K") {
        answer <- convert_k_to_others(to_degree, temperature)
    }
    return(answer)
}
