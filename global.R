# global ------------------------------------------------------------------

# mandatory fields : not relevant here

#fieldsMandatory <- c("name", "favourite_pkg")
#
#labelMandatory <- function(label) {
#  tagList(
#    label,
#    span("*", class = "mandatory_star")
#  )
#}

# CSS for special fields/customization
appCSS <-
  ".mandatory_star { color: red; }
   #error { color: red; }"

# columns to include in df
fieldsUsers <- c(
  "office_date",
  "office_hour_use",
  "figure_use_yn",
  "num",
  "figure_use",
  "other",
  "upload_example",
  "user_impact"
)
fieldsShelby <- c("noted_impact", "quotes", "num_noted", "upload_noted")

# directory to store responses
responsesDirUsers <- file.path("responses/users")
responsesDirShelby <- file.path("responses/shelby")


# time functions for saved files
epochTime <- function() {
  as.integer(Sys.time())
}

humanTime <- function() format(Sys.time(), "%Y%m%d-%H%M%OS")


# function to load saved dfs and concatenate them
loadDataUsers <- function() {
  files <- list.files(file.path(responsesDirUsers), full.names = TRUE)
  data <- lapply(files, read.csv, stringsAsFactors = FALSE)
  data <- do.call(rbind, data)
  data
}

loadDataShelby <- function() {
  files <- list.files(file.path(responsesDirShelby), full.names = TRUE)
  data <- lapply(files, read.csv, stringsAsFactors = FALSE)
  data <- do.call(rbind, data)
  data
}

# options for where figure was used (form question)
figure.use <- c(
  "conference",
  "teaching",
  "comprehensive exam",
  "community outreach",
  "thesis defense",
  "manuscript",
  "thesis",
  "other"
)
