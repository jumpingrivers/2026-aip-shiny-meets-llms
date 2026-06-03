library(bslib)
library(ggplot2)
library(nycflights13)
library(querychat)
library(shiny)

# Create a querychat instance

qc = QueryChat$new(
  data_source = flights,
  table_name = "flights",
  greeting = "Your data analysis is about to take off ✈️. What would you like to do today?",
  extra_instructions = "Refer to the user as \"Captain\" if you need to call them by a name.",
  data_description = "flights-description.md",
  client = ellmer::chat(
    name = "google_gemini/gemini-3-flash-preview"
  )
)

# Add a querychat sidebar

ui = page_sidebar(
  sidebar = qc$sidebar(),
  # We only need fill = FALSE to prevent the table overlapping with the plots below it.
  # If there were no plots underneath, we could allow DTOutput to fill.
  DT::DTOutput("dt", fill = FALSE),
  layout_columns(
    col_widths = breakpoints(sm = 12, md = 6),
    card(
      full_screen = TRUE,
      card_header("Departure Delays"),
      plotOutput("histogram", height = "350px")
    ),
    card(
      full_screen = TRUE,
      card_header("Flights by Airport"),
      plotOutput("bar", height = "350px")
    )
  )
)

# Add a server

server = function(input, output, session) {
  querychat = qc$server()

  output$dt = DT::renderDT({
    DT::datatable(querychat$df())
  })

  output$histogram = renderPlot({
    ggplot(querychat$df(), aes(x = arr_delay)) +
      geom_histogram(binwidth = 10, fill = "#1f77b4", colour = "white", linewidth = 0.4) +
      labs(title = "Histogram of departure delays",
           x = "Departure delay (minutes)")
  }, res = 96)

  output$bar = renderPlot({
    ggplot(querychat$df(), aes(y = origin)) +
      geom_bar(fill = "#1f77b4") +
      labs(title = "Number of flights from each departure airport",
           y = "Departure airport")
  }, res = 96)
}

theme_set(
  theme_classic(base_size = 12, base_family = "sans") +
    theme(plot.margin = margin(10, 15, 10, 10))
)

shinyApp(ui, server)
