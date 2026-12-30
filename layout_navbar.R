library(shiny)

ui <- navbarPage(
    "page title",
    tabPanel("panel 1", "panel_1"),
    tabPanel("panel 2", "poanel_2"),
    navbarMenu("panel 3",
        tabPanel("panel 3.1", "panel_3.1"),
        tabPanel("panel 3.2", "panel_3.2")
    )
)

server <- function(input, output, session) {
  
}

shinyApp(ui, server)