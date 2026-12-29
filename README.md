# Shiny

### Input
- Each input has:
    - inputID - identifier to connect frontend and backend
    - label - human-readable label
    - value - default value

`r xInput("fname", label = "First name: ", value = "John")`
- The input types are as follows:
```r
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