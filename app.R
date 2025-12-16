library(shiny)
library(htmltools)
library(htmlwidgets)
library(ggplot2)

## source a file

source("Data Analysis.R")

ui <- fluidPage(
  # importing the style sheet file for the styling and javascript file for
  ## scripting.
  tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "styles.css"),
    tags$script(src = "script.js"),
    tags$link(rel = "icon", type = "svg", href = "favicon.svg")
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
            "Here we keep the barchart summary for the data",
            plotOutput("chart_output")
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
            class="card1 top-border-radius",
            p(
              class = "text-output-title",
              "Total Number of Survey Takers"
            ),
            p(
              textOutput("number_of_survey_takers") %>% 
                tagAppendAttributes(class = "text-output")
            )
          ),
          div(
            class="card2 top-border-radius",
            p(
              class = "text-output-title",
              "Average Age of Survey Takers"
            ),
            p(
              textOutput("average_age") %>% 
                tagAppendAttributes(class = "text-output")
            ),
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
  output$chart_output <- renderPlot({
    plot_chart()
  })
  
  output$number_of_survey_takers <- renderText({
    number_of_all_survery_takers
  })
  
  output$average_age <- renderText({
    average_age_of_participants
  })
}

shinyApp(ui = ui, server = server)
