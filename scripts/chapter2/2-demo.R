## ===============================================
## Section 2.2: Shinychat

library(shiny)
library(shinychat)

# Set up the chat UI

ui = bslib::page_fillable(
  # shinychat UI
  chat_ui(
    id = "chatbox",
    messages = "Hi! What would you like to learn about?"
  ),
  fillable_mobile = TRUE
)

# Set up the server

server = function(input, output, session) {
  # Create the chat object
  chat = ellmer::chat(
    name = "google_gemini/gemini-2.5-flash-lite",
    system_prompt = "Respond to the user in approximately 10 words where possible."
  )

  observe({
    # Set up asynchronous streaming of user and output prompts
    stream = chat$stream_async(input$chat_user_input)
    chat_append("chatbox", stream)
  }) |>
    bindEvent(input$chat_user_input)
}

# Test the app
shinyApp(ui, server)

# Alternatively, you can use modules to keep individual chats contained.
# Multi-user apps MUST use modules.

ui = bslib::page_fillable(
  chat_mod_ui(
    id = "chatbox",
    messages = "Hi! What would you like to learn about?"
  ),
  fillable_mobile = TRUE
)

# Set up the server

server = function(input, output, session) {
  chat = ellmer::chat(
    name = "google_gemini/gemini-2.5-flash-lite",
    system_prompt = "Respond to the user in approximately 10 words where possible."
  )

  chat_mod_server(id = "chatbox", client = chat)
}

shinyApp(ui, server)

## ===============================================
## Your go!
# File: chapter2/2-exercises.R
# Sections: 2.1 - 2.2
# Time: 10 minutes
countdown::countdown(minutes = 10)

## ===============================================
## Switch to slides

## ===============================================
## Section 2.3: Querychat

library(shiny)
library(bslib)
library(querychat)
library(nycflights13)

# Create a querychat instance

qc = QueryChat$new(
  data_source = flights,
  table_name = "flights",
  greeting = "Your data analysis is about to take off ✈️. What would you like to do today?",
  client = ellmer::chat(
    name = "google_gemini/gemini-2.5-flash-lite"
  )
)

# Add a querychat sidebar

ui = page_sidebar(
  sidebar = qc$sidebar(),
  DT::DTOutput("dt")
)

# Add a server

server = function(input, output, session) {
  querychat = qc$server()

  output$dt = DT::renderDT({
    DT::datatable(querychat$df())
  })
}

shinyApp(ui, server)

## ===============================================
## Your go!
# File: chapter2/2-exercises.R
# Section: 2.3
# Time: 10 minutes
countdown::countdown(minutes = 10)

## ===============================================
## Switch to slides

