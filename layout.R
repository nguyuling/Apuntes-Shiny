library(shiny)

ui <- fluidPage(
    titlePanel("Central limit theorem"),
    sidebarLayout(
        sidebarPanel(
            
        ),
        mainPanel(
            fluidRow(
                column(6, sliderInput("m", "H1 - Number of samples:", 50, min = 1, max = 100)),
                column(6, numericInput("n", "H2 - Number of samples:", 50, min = 1, max = 1000))
            ),
            fluidRow(
                column(5, plotOutput("hist1")),
                column(6, plotOutput("hist2"))
            )
        )
    )
)

server <- function(input, output, session) {
    output$hist1 <- renderPlot({
        means <- replicate(1e4, mean(runif(input$m)))
        hist(means, breaks = 20)
    }, res = 96)
    
    output$hist2 <- renderPlot({
        means <- replicate(1e4, mean(runif(input$m)))
        hist(means, breaks = 20)
    }, res = 96)
}

shinyApp(ui, server)