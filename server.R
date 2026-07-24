server <- function(input, output) {
  # only reveal submit button when mandatory fields are filled
  # no mandatory fields right now
  #observe({
  #  mandatoryFilled <-
  #    vapply(
  #      fieldsMandatory,
  #      function(x) {
  #        !is.null(input[[x]]) && input[[x]] != ""
  #      },
  #      logical(1)
  #    )
  #  mandatoryFilled <- all(mandatoryFilled)
  #
  #  shinyjs::toggleState(id = "submit", condition = mandatoryFilled)
  #})

  formDataUsers <- reactive({
    data <- sapply(fieldsUsers, function(x) input[[x]])
    data <- c(data, timestamp = epochTime())
    data <- t(data)
    data
  })

  formDataShelby <- reactive({
    data <- sapply(fieldsShelby, function(x) input[[x]])
    data <- c(data, timestamp = epochTime())
    data <- t(data)
    data
  })

  saveDataUsers <- function(data) {
    fileName <- sprintf("%s_%s.csv", humanTime(), digest::digest(data))

    write.csv(
      x = data,
      file = file.path(responsesDirUsers, fileName),
      row.names = FALSE,
      quote = TRUE
    )
  }

  saveDataShelby <- function(data) {
    fileName <- sprintf("%s_%s.csv", humanTime(), digest::digest(data))

    write.csv(
      x = data,
      file = file.path(responsesDirShelby, fileName),
      row.names = FALSE,
      quote = TRUE
    )
  }

  # action to take when submit button is pressed
  observeEvent(input$submitUser, {
    shinyjs::disable("submitUser")
    shinyjs::show("submit_msg")
    shinyjs::hide("error")

    tryCatch(
      {
        saveDataUsers(formDataUsers())
        shinyjs::reset("form")
        shinyjs::hide("form")
        shinyjs::show("thankyou_msg")
      },
      error = function(err) {
        shinyjs::html("error_msg", err$message)
        shinyjs::show(id = "error", anim = TRUE, animType = "fade")
      },
      finally = {
        shinyjs::enable("submitUser")
        shinyjs::hide("submit_msg")
      }
    )
  })

  observeEvent(input$submitShelby, {
    shinyjs::disable("submitShelby")
    shinyjs::show("submit_msg")
    shinyjs::hide("error")

    tryCatch(
      {
        saveDataShelby(formDataShelby())
        shinyjs::reset("form")
        shinyjs::hide("form")
        shinyjs::show("thankyou_msg")
      },
      error = function(err) {
        shinyjs::html("error_msg", err$message)
        shinyjs::show(id = "error", anim = TRUE, animType = "fade")
      },
      finally = {
        shinyjs::enable("submitShelby")
        shinyjs::hide("submit_msg")
      }
    )
  })

  observeEvent(input$submit_another, {
    shinyjs::show("form")
    shinyjs::hide("thankyou_msg")
  })

  output$responsesTableUsers <- DT::renderDataTable(
    loadDataUsers(),
    rownames = FALSE,
    options = list(searching = FALSE, lengthChange = FALSE)
  )

  output$responsesTableShelby <- DT::renderDataTable(
    loadDataShelby(),
    rownames = FALSE,
    options = list(searching = FALSE, lengthChange = FALSE)
  )

  output$downloadBtnUsers <- downloadHandler(
    filename = function() {
      sprintf("mimic-google-form_%s.csv", humanTime())
    },
    content = function(file) {
      write.csv(loadDataUsers(), file, row.names = FALSE)
    }
  )

  output$downloadBtnShelby <- downloadHandler(
    filename = function() {
      sprintf("mimic-google-form_%s.csv", humanTime())
    },
    content = function(file) {
      write.csv(loadDataShelby(), file, row.names = FALSE)
    }
  )
}
