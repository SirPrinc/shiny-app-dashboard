library(shiny)
library(htmltools)
library(htmlwidgets)
library(ggplot2)
library(dplyr)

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
            class="barchart-container style-border-top",
            p("Average Salary by Job Title",class="details-for-chart"),
            plotOutput("mtcars_barplot", height = 300, width = 540)
          ),
          div(
            class="compound-bar-container style-border-top",
            "here we keep the compound graph for the data"
          )
        ),
      
      div(
        class="column2",
        div(
          class="map-chart style-border-top",
          "here we keep the map chart"
        ),
        div(
          id="dounut_chart",
          class="donut-chart style-border-top",
          "here we keep the donut chart"
        )
      ),
      
      div(
        class="column3",
        div(
          class="two-summary-cards",
          div(
            class="card1 style-border-top"
          ),
          div(
            class="card2 style-border-top"
          ),
        ),
        div(
          class="half-pie-chart1 style-border-top"
        ),
        div(
          class="half-pie-chart2 style-border-top"
        )
      ),
    )
  )

)

server <- function(input, output) {
  output$mtcars_barplot <- renderPlot({
    mtcars %>%
      transform(cyl = factor(cyl)) %>%   # make cyl categorical
      ggplot(aes(x = cyl)) +
      geom_bar() +
      labs(
        title = "Count of Cars by Number of Cylinders",
        x = "Cylinders",
        y = "Count"
      ) +
      theme_minimal()
    
  })
}

shinyApp(ui = ui, server = server)
