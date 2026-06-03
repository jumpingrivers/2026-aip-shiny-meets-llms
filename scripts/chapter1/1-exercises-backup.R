## ===============================================
# Chapter 1 Exercises

# Some questions do not require you to write code.
# These will have a specific place for you to
# write your answer.

# If you need help:
#    - Look in chapter1/1-demo.R to help you.
#    - Ask for help.

## ===============================================
## Questions

# 1. Set up a chat interface with the LLM by running
#    the code provided below.

library(ellmer)

system_prompt = "You answer in approximately 20 words or less."

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = system_prompt
)

# 2. Ask the LLM what the Python Pandas package is

# Your Q2 code here

# 3. Ask the LLM how to create a Pandas DataFrame

# Your Q3 code here

# 4. Does the answer look plausible?


# 5. Now ask the LLM what the ellmer package is (don't specify the language)

# Your Q5 code here

# 6. Now ask again, this time specifying that it is an R package

# Your Q6 code here

# 7. Do any of the answers look plausible?


# 8. Run the code below to read the contents of the {ellmer}
#    package README.md file into a string.

ellmer_readme = readLines(
  "https://raw.githubusercontent.com/tidyverse/ellmer/refs/heads/main/README.md"
)
ellmer_readme

# 9. Re-initialise the chat interface, this time using the
#    updated system prompt provided below. Then resubmit your
#    user prompt from Q5

system_prompt = paste(
  "You answer in approximately 20 words or less.",
  ellmer_readme
)

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = system_prompt
)

# Your Q9 code here

# 10. Repeat Q9, but this time see if you can get the LLM
#     to throw in some basketball metaphors

chat = chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = # add a system prompt here
)

# Your Q10 code here

