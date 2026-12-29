library(shiny)
library(vroom)
library(tidyverse)
library(ggplot2)

# download datasets
dir.create("neiss")
download <- function(name) {
    url <- "https://raw.github.com/hadley/mastering-shiny/main/neiss/"
    download.file(paste0(url, name), paste0("neiss/", name), quiet = TRUE)
}
download("injuries.tsv.gz")
download("population.tsv")
download("products.tsv")

# read datasets as tibbles
injuries <- vroom::vroom("neiss/injuries.tsv")
population <- vroom::vroom("neiss/population.tsv")
products <- vroom::vroom("neiss/products.tsv")

# exploration
selected <- injuries %>% filter(prod_code == 649) # injuries that uses product for toilet
nrow(selected)
selected %>% count(location, wt = weight, sort = TRUE) # display top 10 locations
selected %>% count(body_part, wt = weight, sort = TRUE) # display top 10 body parts injury
selected %>% count(diag, wt = weight, sort = TRUE) # display top 10 weights
summary <- selected %>% # calculate rate of injuries per 10,000 people by age and sex
    count(age, sex, wt = weight) %>%
    left_join(population, by = c("age", "sex")) %>%
    mutate(rate = n / population * 1e4)
summary %>% # plot age against weighted count of injuries
    ggplot(aes(age, n, colour = sex)) +
    geom_line() +
    labs(y = "Estimated number of injuries")
summary %>% # plot age against rate of injuries
    ggplot(aes(age, rate, colour = sex)) +
    geom_line() +
    labs(y = "Injuries per 10,000 people")

# function to collapse some rows
count_top <- function(df, var, n = 5) {
    df %>%
        mutate({{ var }} := fct_lump(fct_infreq({{ var }}), n = n)) %>%
        group_by({{ var }}) %>%
        summarise(n = as.integer(sum(weight)))
}

ui <- fluidPage(
    fluidRow( # row 1: select product and y a-xis var
        column(8, selectInput(
            "code", "Product",
            choices = setNames(products$prod_code, products$title),
            width = "100%"
        )
        ),
        column(2, selectInput("y", "Y axis", c("rate", "count")))
    ), # row 2: display top 5 features of each table
    fluidRow(
        column(4, tableOutput("diag")),
        column(4, tableOutput("body_part")),
        column(4, tableOutput("location"))
    ),
    fluidRow( # row 3: display plot
        column(12, plotOutput("age_sex"))
    ),
    fluidRow(
        column(2, actionButton("story", "Tell me a story")),
        column(10, textOutput("narrative"))
    )
)

server <- function(input, output, session) {
    # row 1
    selected <- reactive(injuries %>% filter(prod_code == input$code)) # filter in the selected rows
    
    # row 2
    output$diag <- renderTable(
        count_top(selected(), diag),
        width = "100%"
    )
    output$body_part <- renderTable(
        count_top(selected(), body_part),
        width = "100%"
    )
    output$location <- renderTable(
        count_top(selected(), location),
        width = "100%"
    )
    
    # row 3
    summary <- reactive({ # group selected injuries by age and sex, compute rate
        selected() %>%
            count(age, sex, wt = weight) %>%
            left_join(population, by = c("age", "sex")) %>%
            mutate(rate = n / population * 1e4)
    })
    
    output$age_sex <- renderPlot({
        if (input$y == "count") {
            summary() %>%
                ggplot(aes(age, n, colour = sex)) +
                geom_line() +
                labs(y = "Estimated number of injuries")
        } else {
            summary() %>%
                ggplot(aes(age, rate, colour = sex)) +
                geom_line(na.rm = TRUE) +
                labs(y = "Injuries per 10,000 people")
        }
    }, res = 96)
    
    # row 4
    narrative_sample <- eventReactive(
        list(input$story, selected()),
        selected() %>% pull(narrative) %>% sample(1)
    )
    
    output$narrative <- renderText(narrative_sample())
}

shinyApp(ui, server)