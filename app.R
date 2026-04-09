#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

figure.use <- c("conference", "teaching", "comprehensive exam", 
                "community outreach", "thesis defense", "manuscript",
                "thesis", "other")


library(shiny)

# Define UI for application that draws a histogram
ui <- fluidPage(
  theme = bslib::bs_theme(bootswatch = "vapor"),
  
  tabsetPanel(
    tabPanel("Users",
             titlePanel("How have you used Shelby's work?"),
  
             fluidRow(
               column(6,
                      dateInput("office-date", "Office Hours")
                      ),
  
               column(3,
                     "Did you attend?",
                     checkboxInput("attendance", "Yes", value = F)
                     )
               ),
             
             fluidRow(
               column(6,
                      checkboxInput("figure-use-yn", "Did you use Shelby's figure(s) in your work?", value = F)
                      ),
               column(3,
                      "How many did you use?",
                      numericInput("num", "", value = 0, min = 0, max = 25),
                      )
               ),
             
             fluidRow(
               column(6,
                      "What did you use the figures for?",
                      selectInput("figure-use", "", figure.use, multiple = TRUE)
                      ),
               column(6,
                      "If you selected 'other', what was the use case?",
                      textInput("other", "")
                      )
               ),
             
             fileInput("upload-example", "Feel free to upload a screenshot or example of how you used Shelby's work", width = '80%'),
             
             textAreaInput("user-impact", "What is the impact of Shelby's art on your work?", width = '100%', rows = 5)
             ),
    
    tabPanel("Shelby Input"),
    tabPanel("Shelby Output")

  ))

# Define server logic required to draw a histogram
server <- function(input, output) {
  
  
}

# Run the application 
shinyApp(ui = ui, server = server)
