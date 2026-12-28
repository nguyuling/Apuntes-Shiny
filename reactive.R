library(shiny)
library(reactable)
library(ggplot2)

# accept x1 and x2 values to plot
freqpoly <- function(x1, x2, binwidth = 0.1, xlim = c(-3, 3)) {
    df <- data.frame(
        x = c(x1, x2),
        g = c(rep("x1", length(x1)), rep("x2", length(x2)))
    )
    
    ggplot(df, aes(x, colour = g)) +
        geom_freqpoly(binwidth = binwidth, size = 1) +
        coord_cartesian(xlim = xlim)
}

# accept x1 and x2 values to compute t test stats and format for output
t_test <- function(x1, x2) {
    test <- t.test(x1, x2)
    sprintf(
        "p value: %0.3f\n[%0.2f, %0.2f]",
        test$p.value, test$conf.int[1], test$conf.int[2]
    )
}

# user interface
ui <- fluidPage(
    textInput("name", "What's your name?"),
    textOutput("greeting"),
    
    fluidRow( # norm dist settings
        column(4, "Distribution 1", # set norm dist 1
               numericInput("n1", label = "n", value = 1000, min = 1),
               numericInput("mean1", label = "µ", value = 0, step = 0.1),
               numericInput("sd1", label = "σ", value = 1e4, min = 0.1, step = 0.1)
        ),
        column(4, "Distribution 2", # set norm dist 2
               numericInput("n2", label = "n", value = 1000, min = 1),
               numericInput("mean2", label = "µ", value = 0, step = 0.1),
               numericInput("sd2", label = "σ", value = 0.5, min = 0.1, step = 0.1)
        ),
        column(4, "Distribution 3", # set binwidth and range
               numericInput("binwidth", label = "Bin width", value = 0.1, step = 0.1),
               sliderInput("range", label = "range", value = c(-3, 3), min = -5, max = 5)
        )
    ),
    
    fluidRow( # graph plotting
        column(9, plotOutput("hist")), # plot the norm dists
        column(3, verbatimTextOutput("ttest")) # display the t test stats
    )
)


# back end
server <- function(input, output, session) {
    string <- reactive(paste0("Hello ", input$name, "!"))
    output$greeting <- renderText(string())
    
    x1 <- reactive(rnorm(input$n1, input$mean1, input$sd1)) # define x1 settings in reactive
    x2 <- reactive(rnorm(input$n2, input$mean2, input$sd2)) # define x2 settings in reactive
    
    output$hist <- renderPlot({ # pass to plot function, the x1, x2 settings, binwidth and xlim
        freqpoly(x1(), x2(), binwidth = input$binwidth, xlim = input$range)
    }, res = 96)
    
    output$ttest <- renderText({ # pass to t test the x1 and x2 settings
        t_test(x1(), x2())
    })
}

shinyApp(ui, server)