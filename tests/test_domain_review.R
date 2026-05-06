source("R/domain_review.R")

item <- list(signal=56, slack=50, drag=14, confidence=91)
stopifnot(domain_review_score(item) == 211)
stopifnot(domain_review_lane(item) == "ship")
