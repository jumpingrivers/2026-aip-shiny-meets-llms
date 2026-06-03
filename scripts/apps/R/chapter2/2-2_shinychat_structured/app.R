library(bslib)
library(ellmer)
library(shiny)
library(shinychat)

ui = page_fluid(
  lang = "en",
  title = "Structured Query application",
  h1("Structured Query application"),
  layout_columns(
    card(
      card_title("Query format"),
      # Advanced TODO: It's possible to dynamically increase and
      # decrease the number of columns, especially now we've made a
      # module to capture each variable input through a set of 3 inputs.
      # How could you use Shiny's addUI() and removeUI() to do this?
      # How would you modify the server-code accordingly?
      structure_element_ui("var_1"),
      structure_element_ui("var_2"),
      structure_element_ui("var_3")
    ),
    div(
      card(
        textAreaInput("question", "Enter your query"),
        actionButton("submit", "Submit"),
        class = "border-primary"
      ),
      card(
        card_title("Results"),
        DT::DTOutput("results"),
        class = "border-dark"
      )
    )
  ),
  fillable = TRUE
)

# Set up the server

server = function(input, output, session) {
  gemini = chat(
    name = "google_gemini/gemini-2.5-flash-lite"
  )

  type_specification = reactive({
    type_array(
      type_object(
        .description = NULL,
        !!!c(
          # Each of these returns something in the format:
          # col_name = type_datatype("description")
          structure_element_server("var_1"),
          structure_element_server("var_2"),
          structure_element_server("var_3")
        )
      )
    )
  }) |>
    bindEvent(input$submit)

  output$results = DT::renderDT(
    gemini$chat_structured(
                           input$question,
                           type = type_specification())
  ) |>
    bindEvent(input$submit)
}

shinyApp(ui, server)
