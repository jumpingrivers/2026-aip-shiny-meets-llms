structure_element_ui = function(id) {
  ns = shiny::NS(id)
  bslib::layout_columns(
    shiny::textInput(ns("name"), "Variable name"),
    shiny::selectInput(
      ns("type"),
      "Data type",
      choices = c("String", "Boolean", "Integer", "Number")
    ),
    shiny::textInput(ns("description"), "Description")
  )
}

structure_element_server = function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    data_type = shiny::reactive(
      switch(input$type,
        String = ellmer::type_string,
        Boolean = ellmer::type_boolean,
        Integer = ellmer::type_integer,
        Number = ellmer::type_number
      )
    )

    rlang::list2("{input$name}" := data_type()(input$description))
  })
}
