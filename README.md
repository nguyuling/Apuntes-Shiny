# Shiny Application for R

### Input
- Each input has: `xInput("fname", label = "First name: ", value = "John")`
    - inputID - identifier to connect frontend and backend
    - label - human-readable label
    - value - default value

- The input types are as follows:
```r
    library(shiny)
    
    ui <- fluidPage(
        textInput(),
        textAreaInput(),        # expandable text area
        passwordInput(),
        numericInput(),
        dateInput(),
        dateRangeInput(),
        
        selectInput()           # drop-down
        sliderInput()           # range of value
        radioButtons()          # single-select
        checkboxInput()         # single box only
        checkboxGroupInput()    # multi-select boxes
        
        fileInput()             # select file from local
        actionButton()          # with multiple sizes and classes
    )
```

### Output
- Refer mapping table below for the output types in ui and their respective backend in server:

| ui | server |
| --- | --- |
| `textOutput()` | `renderText()` |
| `verbatimTextOutput()` | `renderPrint()` |
| `tableOutput()` | `renderTable()` |
| `dataTableOutput()` | `renderDT()` |
| `plotOutput()` | `renderPlot()` | 

- Example usage for each output type:
```r
    library(shiny)
    library(DT)
    library(ggplot2)
    
    ui <- fluidPage(
        textOutput("text"),
        verbatimTextOutput("code"),
        tableOutput("static"),
        dataTableOutput("dynamic"),
        plotOutput("plot", width = "400px")
    )
    
    server <- function(input, output, session) {
        output$text <- renderText("")
        output$code <- renderPrint(summary())   # console-liked text display
        output$static <- renderTable(df)
        output$dynamic <- renderDT(df, options = list(pageLength = 5))  # interactive table with filter, page, sort
        output$plot <- renderPlot(plot(), res = 96)
    }
```

### Reactibility
- Types of reactability are as described below:
```r
    library(shiny)
    library(reactable)
    
    reactive(paste0("Hi ", input$name)) # immediate reaction after user input
    
    reactive({                          # automatic simulation
        reactiveTimer(500)              # every 500 ms / twice every sec
        ...
    })
    
    eventReactive(                      # event-triggered simulation
        input$isClicked,                # simulate only when clicked
        { ... }
    )
```

### Guide and Debugging
- Use `shinyapp` for code snippet template.
- Use  `cmd` + `shift` + `enter` as **Run App** button.
- In the **Run App** dropdown, choose **Run in Viewer Pane** (in RStudio), **Run in Window** (individual tab) or **Run External** (show in browser tab).
- Traceback is automatically print in the console if any error.
- Use breakpoint to check the codes block by block.
- Use `message(glue("X is {x}"))` in a reactive or observeEvent block.
- Create **reprex** (reproducible example) to seek for help from the Shiny community.
    - use built-in dataset (e.g. mtcars, iris), instead of data loading from local storage
    - use `dput(X)` to allow others to recreate the exact same R object
    - if inevitable, host dataset on GitHub or make zip file, and set general file path
    - make reprex as short and simple as possible
    
### Layout, Themes, HTML
- Single-poge layout
    ```r
    ui <- fluidPage(
        titlePanel(""),
        sidebarLayout(
            sidebarPanel(),
            mainPanel(
                fluidRow(
                    column(6, textInput()),
                    column(6, numericInput())
                ),
                fluidRow( ... )
            )
        )
    )
    ```

- Multi-page layout

    - Using tabset panel: `fluidPage` > `tabsetPanel` > `tabPanel`
        ```r
        ui <- fluidPage(
            tabsetPanel(
                tabPanel("Tab 1",
                    fluidRow( ... )
                ),
                tabPanel("Tab 2"),
                tabPanel("Tab 3")
            )
        )
        ```

    - Using navigation list panel: `fluidPage` > `navlistPanel` > `tabPanel`
        ```r
        ui <- fluidPage(
            navlistPanel(
                id = "tabset",
                "Heading 1",
                tabPanel("panel 1", "Panel one contents"),
                "Heading 2",
                tabPanel("panel 2", "Panel two contents"),
                tabPanel("panel 3", "Panel three contents")
            )
        )
        ```
    
    - Using navigation bar layout: `navbarPage` > `tabPanel`
        ```r
        ui <- navbarPage(
            "page title",
            tabPanel("panel 1", "panel_1"),
            tabPanel("panel 2", "poanel_2"),
            navbarMenu("panel 3",
                tabPanel("panel 3.1", "panel_3.1"),
                tabPanel("panel 3.2", "panel_3.2")
            )
        )
        ```