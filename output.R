library(shiny)
library(DT)

ui <- fluidPage(
    textOutput("text"),
    verbatimTextOutput("code"),
    tableOutput("static"),
    dataTableOutput("dynamic"),
    plotOutput("plot", width = "400px")
)

server <- function(input, output, session) {
    output$text <- renderText("Hello World!")   # use ({ <content> }) when block contains multiple lines
    output$code <- renderPrint(summary(1:10))
    output$static <- renderTable(head(mtcars))
    output$dynamic <- renderDT(mtcars, options = list(pageLength = 5))
    output$plot <- renderPlot(plot(1:5), res = 96)
}

shinyApp(ui, server)