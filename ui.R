ui <- fluidPage(
  shinyjs::useShinyjs(),
  shinyjs::inlineCSS(appCSS),
  theme = bslib::bs_theme(bootswatch = "vapor"),

  tabsetPanel(
    tabPanel(
      "Users",
      titlePanel("How have you used Shelby's work?"),

      fluidRow(
        column(
          6,
          dateInput(
            "office_date",
            "When did you attend office hours?",
            format = "yyyy-mm-dd"
          )
        ),

        column(
          3,
          textAreaInput(
            "office_hour_use",
            'What did Shelby help you with?',
            width = '100%',
            rows = 5
          )
        )
      ),

      fluidRow(
        column(
          6,
          checkboxInput(
            "figure_use_yn",
            "Did you use Shelby's drawing(s) in your work?",
            value = F
          )
        ),
        column(
          3,
          "How many did you use?",
          numericInput("num", "", value = 0, min = 0, max = 25),
        )
      ),

      fluidRow(
        column(
          6,
          "What did you use the figures for?",
          selectInput("figure_use", "", figure.use, multiple = TRUE)
        ),
        column(
          6,
          "If you selected 'other', what was the use case?",
          textInput("other", "")
        )
      ),

      fileInput(
        "upload_example",
        "Feel free to upload a screenshot or example (e.g., before/after) of how you used Shelby's work",
        width = '80%'
      ),

      textAreaInput(
        "user_impact",
        "In your own words, what is the impact of Shelby's art on your work?",
        width = '100%',
        rows = 5
      ),

      actionButton("submitUser", "Submit", class = "btn-primary"),

      shinyjs::hidden(
        span(id = "submit_msg", "Submitting..."),
        div(id = "error", div(br(), tags$b("Error: "), span(id = "error_msg")))
      )
    ),

    shinyjs::hidden(
      div(
        id = "thankyou_msg",
        h3("Thanks, your response was submitted successfully!"),
        actionLink("submit_another", "Submit another response")
      )
    ),

    tabPanel(
      "Shelby Input",
      textAreaInput(
        "noted_impact",
        "Musings on my work's impact on others",
        width = '100%',
        rows = 5
      ),

      textAreaInput(
        "quotes",
        "Nice things people have said about my work",
        width = '100%',
        rows = 5
      ),

      numericInput(
        "num-noted",
        "Tally: I saw my drawing(s) in someone's work",
        value = 0,
        min = 0,
        max = 25
      ),

      fileInput(
        "upload_noted",
        "Screenshot/photo of my work in the wild",
        width = '80%'
      ),

      actionButton("submitShelby", "Submit", class = "btn-primary"),

      shinyjs::hidden(
        span(id = "submit_msg", "Submitting..."),
        div(id = "error", div(br(), tags$b("Error: "), span(id = "error_msg")))
      ),
      shinyjs::hidden(
        div(
          id = "thankyou_msg",
          h3("Response was submitted successfully!"),
          actionLink("submit_another", "Submit another response")
        )
      )
    ),
    tabPanel(
      "Shelby Output",

      div(
        id = "tableUsers",
        h3("User Form Responses"),
        DT::dataTableOutput("responsesTableUsers")
      ),

      downloadButton("downloadBtnUsers", "Download user responses"),

      div(
        id = "tableShelby",
        h3("Shelby Form Responses"),
        DT::dataTableOutput("responsesTableShelby")
      ),

      downloadButton("downloadBtnShelby", "Download Shelby's responses")
    )
  )
)
