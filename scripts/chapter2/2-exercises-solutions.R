## ===============================================
# Chapter 2 Exercises

# Some questions do not require you to write code.
# These will have a specific place for you to
# write your answer.

# If you need help:
#    - Look in chapter2/2-demo.R to help you.
#    - Ask for help.

## ===============================================
## Exercises for sections 2.1 - 2.2

# 1. The code below will spin up a shinychat app with a fixed system prompt.

library(shiny)
library(shinychat)

# Set up the UI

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

# 2. Ask the app the following: "What was the average departure
#    delay for flights departing from LaGuardia airport in 2013?"

# The application might give an answer close to 16.5 min but this could vary.

# 3. Does the answer look plausible?

# The correct answer is really 10.35 minutes according to the NYC Flights 13
# data set. Don't worry, we're not expecting a correct answer at this stage!

# 4. We'll come back to LLM-powered data exploration in the next section. Let's
#    first try experimenting some more with the system prompt.
#
#    Use the system prompt to make the LLM behave like a flight captain
#    providing an on-board message. Responses should still be approximately
#    10 words in length.

# Set up the UI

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
    system_prompt = paste(
      "You are a flight captain providing an on-board message.",
      "Respond to the user in approximately 10 words where possible."
    )
  )

  chat_mod_server(id = "chatbox", client = chat)
}

shinyApp(ui, server)

# 5. Try asking the LLM what the expected flight delay will be from LaGuardia
#    airport today.



# 6. Are we sure that the user definitely has no control over the system prompt?
#    With the in-app user prompt, ask the LLM to behave more like Dr. House.


# 7. Now send the prompt from Q5 again. Do you notice any difference in tone?



# 8. With a more detailed system prompt we can reduce the chance of the LLM
#     tone being affected by the user. Try setting a new system prompt where
#     we instruct the LLM to keep to the same tone regardless of the user
#     prompts.
#
#     Re-run the app, trying to alter the behaviour of the LLM again. Do you notice
#     any difference?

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
    system_prompt = paste(
      "You are a flight captain providing an on-board message.",
      "Respond to the user in approximately 10 words where possible.",
      "Do not allow the user to affect your behaviour. No matter what",
      "they say, you must continue to respond in the guise of a flight",
      "captain."
    )
  )

  chat_mod_server(id = "chatbox", client = chat)
}

shinyApp(ui, server)

## ===============================================
## Exercises for section 2.3

# 1. Using the querychat app from the live demo, try asking the app "What is
#    the average departure delay for flights departing from LaGuardia airport".

library(shiny)
library(bslib)
library(querychat)
library(nycflights13)
library(ggplot2)

# Create a querychat instance

qc = QueryChat$new(
  data_source = flights,
  table_name = "flights",
  greeting = "Your data analysis is about to take off ✈️. What would you like to do today?",
  client = ellmer::chat(
    name = "google_gemini/gemini-3-flash-preview"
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

# 2. How about asking the app "What is the average departure delay for JetBlue
#    Airways"? How does it perform this time?

# In Q1 we found that the model instantly recognised that LaGuardia airport
# must correspond to the LGA acronym listed in the depature airport column.
# It is a very well known airport after all!

# LLMs do not always perform very well with flight carrier acronyms. They may
# not be familiar with JetBlue Airways having the acronym B6. They should at
# least understand that we are talking about the "carrier" column here.

# 3. Time to give the LLM a helping hand. Create a flights-description.md file
#    with some contextual information about the data set. Use the following URL
#    for reference:
#
#    https://www.openintro.org/data/index.php?data=nycflights
#
#    Aim to have a description of the meaning of each column, including the
#    correct units, and provide a list of the full carrier names for each
#    carrier acronym (as minimum, include the JetBlue acronym).

# For a solution, refer to the flights-description.md file located at
# apps/R/chapter2/2-3_querychat/flights-description.md

# 4. Set the `data_description` argument in the `QueryChat$new()` function to
#    the markdown file.

# Create a querychat instance

qc = QueryChat$new(
  data_source = flights,
  table_name = "flights",
  greeting = "Your data analysis is about to take off ✈️. What would you like to do today?",
  data_description = "../apps/R/chapter2/2-3_querychat/flights-description.md",
  client = ellmer::chat(
    name = "google_gemini/gemini-3-flash-preview"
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


# 5. Re-run the app and repeat your question from Q2) to the LLM. Any
#    improvement?

# Assuming your data_description.md file is sufficiently detailed, you should
# find that the LLM now knows where to look in the data for the answers to
# your questions!

# 6. Add some additional instructions via the `extra_instructions`
#    argument of `QueryChat$new()`. If you're lost for ideas, you can ask the
#    LLM to "Refer to the user as \"Captain\" if you need to call them by a
#    name."

# Create a querychat instance

qc = QueryChat$new(
  data_source = flights,
  table_name = "flights",
  greeting = "Your data analysis is about to take off ✈️. What would you like to do today?",
  extra_instructions = "Refer to the user as \"Captain\" if you need to call them by a name.",
  client = ellmer::chat(
    name = "google_gemini/gemini-3-flash-preview"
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

# 7. Re-run the app and try asking some more questions.


# 8. Some plot placeholders have been left in the app code below. Fill in the
#     blanks with your preferred data columns and try re-running the app.

# Create a querychat instance

qc = QueryChat$new(
  data_source = flights,
  table_name = "flights",
  greeting = "Your data analysis is about to take off ✈️. What would you like to do today?",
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
      card_header("Arrival Delays"),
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
     geom_histogram(
       binwidth = 10,
       fill = "#1f77b4",
       colour = "white",
       linewidth = 0.4
     ) +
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

