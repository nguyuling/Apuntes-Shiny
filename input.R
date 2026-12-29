library (shiny)
library(ggplot2)

# input
#   inputID - identifier toconnect frontend and backend
#   label - human-readable label
#   value - default value

animals <- c("dog", "cat", "mouse", "bird", "other", "I hate animals")

ui <- fluidPage( # frontend
    textInput("name", "What's your name?"),
    textAreaInput("story", "Tel me about yourself", rows = 3),
    passwordInput("password", "What's your password?"),
    numericInput("num", "Number one", value = 0, min = 0, max = 100),
    dateInput("dob", "When were you born?", value = "2003-01-01", max = Sys.Date()),
    dateRangeInput("holiday", "When do you want to go on vacation next?", start = Sys.Date()),
    
    selectInput("state", "What's your favourite state?", state.name, multiple = TRUE),
    sliderInput("num2", "Number two", value = 50, min = 0, max = 100, animate = TRUE), # use slider only for small range
    radioButtons("animal", "What's your favourite animal?", animals),
    radioButtons("rb", "Choose one:",
                 choiceNames = list(icon("angry"), icon("smile"), icon("sad-tear")),
                 choiceValues = list("angry", "happy", "sad")),
    checkboxInput("cleanup", "Clean up?", value = TRUE),
    checkboxGroupInput("animal", "What animals do you like?", animals),
    
    fileInput("upload", NULL),
    
    fluidRow(
        actionButton("primary", "Primary", icon = icon("plus-sign", lib = "glyphicon"), class = "btn-primary"),
        actionButton("success", "Success", icon = icon("ok-sign", lib = "glyphicon"), class = "btn-success"),
        actionButton("info", "Info", icon = icon("info-sign", lib = "glyphicon"), class = "btn-info"),
        actionButton("warning", "Warning!", icon = icon("minus-sign", lib = "glyphicon"), class = "btn-warning"),
        actionButton("danger", "Danger!", icon = icon("remove-sign", lib = "glyphicon"), class = "btn-danger")
    ),
    fluidRow(
        actionButton("large", "Large", class = "btn-lg"),
        actionButton("small", "small", class = "btn-sm"),
        actionButton("xs", "xs", class = "btn-xs"),
    ),
    fluidRow(
        actionButton("quit", "Quit", class = "btn-block")
    )
)

server <- function(input, output, session) { # backend
    
}

shinyApp(ui, server)