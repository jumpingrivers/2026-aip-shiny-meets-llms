## ===============================================
## Section 3.2: Implementation in R

# Load the {ragnar} package

library(ragnar)

# In the chapter 1 exercise we provided the {ellmer} package README contents as
# a system prompt to the LLM. Let's follow a similar procedure using a RAG.

url = "https://raw.githubusercontent.com/tidyverse/ellmer/refs/heads/main/README.md"

# Create a Markdown object

md = read_as_markdown(url)
md

# Split the Markdown text into chunks

chunks = markdown_chunk(md)
chunks

# Inspect the chunks

ragnar_chunks_view(chunks)

# Build the RAG store with vector embedding for Google Gemini

store = ragnar_store_create(
  embed = embed_google_gemini()
)

# Insert the labelled Markdown chunks into the store

ragnar_store_insert(store, chunks)

# IMPORTANT: add a search index to the store (otherwise we can't pull out
# contextual info for the LLM)

ragnar_store_build_index(store)

# Retrieve contextual info based on some input text

relevant_knowledge = ragnar_retrieve(
  store,
  text = "How do I install the ellmer package?"
)

# Inspect the relevant chunks

View(relevant_knowledge)

# Create a `chat` object for interacting with Google Gemini

chat = ellmer::chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = paste("You answer in approximately 10 words or less.",
                        "Use the knowledge store which is extracted from",
                        "the ellmer package documentation.")
)

# Register your `chat` object with the RAG store

ragnar_register_tool_retrieve(chat, store)

# Ask the LLM the question from before

chat$chat("How do I install the ellmer package?")

chat$chat("Where did you get that answer?")

## ===============================================
## Your go!
# File: chapter3/3-exercises.R
# Time: 15 minutes
countdown::countdown(minutes = 15)

## ===============================================
## Switch to slides

