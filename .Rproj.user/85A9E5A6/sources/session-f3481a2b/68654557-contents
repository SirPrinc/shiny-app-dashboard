library(shiny)
library(htmltools)
library(htmlwidgets)

ui <- fluidPage(
  # importing the style sheet file for the styling
  tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "styles.css")
  ),
  
  ## importing the js file for scripting.
  tags$head(
    tags$script(src = "script.js")
  ),
  
  tagList(
    suppressDependencies("bootstrap"),
    titlePanel(div("This is my app", class = "title-panel")),
  
    tags$h1("This is a paragraph for the app.",
            class = "first-header"),
    tags$button("Click",
                id="button1",
                class="button-element",
                )
  ),
  tags$h1("",id="to-display")
  
  
  # Application title
  
)

server <- function(input, output) {}

shinyApp(ui = ui, server = server)
