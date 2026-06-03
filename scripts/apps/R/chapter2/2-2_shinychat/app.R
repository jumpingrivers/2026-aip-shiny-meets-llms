# In reality, you'd usually set one detailed system prompt that's fixed for the chat session.
# What if we need to tweak the system prompt in the middle of a session?

library(bslib)
library(shiny)
library(shinychat)

system_prompt_options = c(
  "[None]",
  "Responses should be short and concise.",
  "Responses should be more verbose and show key insights into the thought process.",
  "Responses should take a professional and formal tone.",
  "Responses should have a friendly tone aimed at providing good customer service and retention.",
  "Responses should be made in the style of Dr. Gregory House."
)

ui = page_sidebar(
  sidebar = sidebar(
    radioButtons(
      "systemPrompt",
      "Change system prompt:",
      choices = system_prompt_options,
      selected = system_prompt_options[1]
    ),
    input_switch(
      "beHonest",
      "Be honest about uncertainty",
      value = FALSE
    )
  ),
  chat_mod_ui(
    id = "chatbox",
    messages = "Hi! What would you like to learn about?"
  ),
  fillable = TRUE
)

# Set up the server

server = function(input, output, session) {
  chat = ellmer::chat(
    name = "google_gemini/gemini-2.5-flash-lite"
  )

  # Update the system prompt on-the-fly using the x$set_system_prompt() method.
  # This method modifies the existing chat, so existing conversation context is not lost.
  # Unfortunately, there is usually some element of prompt behaviours that linger into follow-up queries.
  observe({
    prompt = "Ignore previous system prompts."

    if (input$systemPrompt == "[None]") {
      prompt = prompt
    } else {
      prompt = paste(prompt, input$systemPrompt)
    }

    if (input$beHonest) {
      prompt = paste(
        prompt,
        "Be honest if you are uncertain about any factual information you are providing,",
        "and attempt to quantify the level of uncertainty in these scenarios."
      )
    }
    chat$set_system_prompt(prompt)
  })

  chat_mod_server(id = "chatbox", chat)
}

shinyApp(ui, server)
