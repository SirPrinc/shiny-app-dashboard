library(shiny)
library(htmltools)
library(htmlwidgets)
library(ggplot2)

ui <- fluidPage(
  # importing the style sheet file for the styling and javascript file for
  ## scripting.
  tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "styles.css"),
    tags$script(src = "script.js")
  ),
  
  
  tagList(
    suppressDependencies("bootstrap"),
    div(
      class = "title-container",
      tags$h1(
        "Data Professionalism Summary Breakdown."
      ),
    ),
    div(
      class="grid-container",
      div(class="column1",
          div(
            class="barchart-container top-border-radius",
            "Here we keep the barchart summary for the data"
          ),
          div(
            class="compound-bar-container top-border-radius",
            "here we keep the compound graph for the data"
          )
        ),
      
      div(
        class="column2",
        div(
          class="map-chart top-border-radius",
          "here we keep the map chart"
        ),
        div(
          id="dounut_chart",
          class="donut-chart top-border-radius",
          "here we keep the donut chart"
        )
      ),
      
      div(
        class="column3",
        div(
          class="two-summary-cards",
          div(
            class="card1 top-border-radius"
          ),
          div(
            class="card2 top-border-radius"
          ),
        ),
        div(
          class="half-pie-chart1 top-border-radius"
        ),
        div(
          class="half-pie-chart2 top-border-radius"
        )
      ),
    )
  )

)

server <- function(input, output) {
  observeEvent(input$some_event, { # Trigger insertion based on an event
    insertUI(
      selector = "#dounut_chart", # Target the div by its ID
      ui = plotOutput("my_chart_output") # The UI element to insert
    )
  })
  
  output$my_chart_output <- renderPlot({
    # Your R charting code here (e.g., ggplot2)
    ggplot(mtcars, aes(mpg, hp)) + geom_point()
  })
}

shinyApp(ui = ui, server = server)
