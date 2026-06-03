## ===============================================
## Section 1.2: Connecting to LLM APIs

library(ellmer)

# Set up the chat interface

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  # More on the system prompt later!
  system_prompt = "You answer in approximately 20 words or less."
)

# See https://ellmer.tidyverse.org/#providers for a list of all providers

## ===============================================
## User prompts

# Let's test some general knowledge...

chat$chat("What happened in 1066?")
chat$chat("Who was the first person to set foot on the moon?")

# How about something more obscure?

chat$chat("What is the North East Data Science meetup?")

# Be careful: it's stating information as fact but it
# might just be an educated guess based on the name
# "North East Data Science meetup"

# Let's try to get an honest answer

chat$chat(
  paste(
    "What is the North East Data Science meetup?",
    "Please be honest if you don't know the answer."
  )
)

# Requesting shorter answers

chat$chat("Summarise what happened in 1066 in no more than 5 words")

# Testing real-time knowledge

chat$chat("What is today's date?")

## ===============================================
## System prompts

# Controlling style of outputs

system_prompt = paste(
  "You are a university professor who understands",
  "how to make history fun and exciting. You also love",
  "bird watching and enjoy bird-related metaphors.",
  "You provide concise answers that are 50 words or less."
)

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = system_prompt
)

chat$chat("What happened in 1066?")

## ===============================================
## Your go!
# File: chapter1/1-exercises.R
# Time: 10 minutes
countdown::countdown(minutes = 10)

