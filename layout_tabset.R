library(shiny)

ui <- fluidPage(
    sidebarLayout(
        sidebarPanel(
            textOutput("panel")
        ),
        mainPanel(
            tabsetPanel(
                id = "tabset",
                tabPanel("panel 1", "panel_1",
                    fluidRow(
                        column(6, textInput("id", "ID", "username")),
                        column(6, passwordInput("pass", "Password"))
                    ),
                    fluidRow(
                        column(12, sliderInput("age", "Age", min = 0, max = 150, value = 18))
                    ),
                    tabsetPanel(
                        tabPanel("panel 1.1", "panel_1.1",
                                fluidRow(
                                    column(6, textInput("id", "ID", "username")),
                                    column(6, passwordInput("pass", "Password"))
                                )
                        ),
                        tabPanel("panel 1.2", "panel_1.2",
                                fluidRow()
                        )
                    )
                ),
                tabPanel("panel 2", "panel_2"),
                tabPanel("panel 3", "panel_3")
            )
        )
    )
)

server <- function(input, output, session) {
    output$panel <- renderText({
        paste("Current panel: ", input$tabset)
    })
}

shinyApp(ui, server)