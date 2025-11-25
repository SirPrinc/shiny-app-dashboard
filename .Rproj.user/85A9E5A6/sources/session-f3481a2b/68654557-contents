library(shiny)
library(htmltools)
library(htmlwidgets)

ui <- fluidPage(
  
  tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "styles.css")
  ),
  tags$head(
    tags$script(src = "script.js")
  ),
  
  # Application title
  titlePanel(div("This is my app", class = "title-panel")),
  
  tags$h1("This is a paragraph for the app.",
          class = "first-header"),
  tags$button("Click",
              id="button1",
              class="button-element",
              )
)

server <- function(input, output) {}

shinyApp(ui = ui, server = server)
