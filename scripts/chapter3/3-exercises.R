## ===============================================
# Chapter 3 Exercises

# Some questions do not require you to write code.
# These will have a specific place for you to
# write your answer.

# If you need help:
#    - Look in chapter3/3-demo.R to help you.
#    - Ask for help.

## ===============================================
## Exercises for sections 3.1 - 3.2

# 1. The URL provided below points to the PDF version of the "Efficient R
#    Programming" textbook. Read the contents of this webpage into a Markdown
#    object using {ragnar}.

library(ragnar)

url = "https://csgillespie.github.io/efficientR/"

# Your Q1 code here

# 2. Now split the Markdown document into chunks. Assign the chunks to a
#    variable called `chunks`.

# Your Q2 code here

# 3. Visually inspect the chunks by running the code provided below. How many
#    chunks do we have and what is their context?

ragnar_chunks_view(chunks)

# Your Q3 answer here

# 4. Build a RAG knowledge store with an embedding that is appropriate
#    for Google Gemini models. Insert the chunked Markdown data from Q3 and
#    remember to build the store index.

# Your Q4 code here

# 5. Retrieve any information from the RAG knowledge store that relates to the
#    text "Who are the authors of \"Efficient R Programming\"?". Assign this
#    to a variable called `relevant_knowledge`.

# Your Q5 code here

# 6. Inspect the output by running the code provided below. How many of the
#    original chunks have been returned?

View(relevant_knowledge)

# Your Q6 answer here

# 7. Now add Chapter 7 (Efficient Optimisation) to the RAG store. The URL for
#    this chapter is provided below. Remember to rebuild the store index when
#    you are finished.

url = "https://csgillespie.github.io/efficientR/performance.html"

# Your Q7 code here

# 8. Inspect the full contents of the store by running the code provided below.
#    You should find that you still have the original chunks from the Preface
#    as well as the new chunks from Chapter 7.

ragnar_store_inspect(store)

# 9. Rerun your answer to Q5 with your updated store. Which chunks are
#    regarded as highly relevant to the question?

# Your Q9 code here

# 10. Time for a more technical question. Pull out the chunks that are relevant
#     to the question "What are some good practices for parallel computing in
#     R?"

# Your Q10 code here


# 11. Now that we have built and tested our RAG store, it's time to connect it
#     up to Google Gemini using ellmer.
#
#     The code below will create a `chat` object. Register this with the RAG
#     store.

chat = ellmer::chat(
  name = "google_gemini/gemini-2.5-flash-lite",
  system_prompt = paste("You answer in approximately 10 words or less.",
                        "Use the knowledge store which is extracted from",
                        "Efficient R Programming.")
)

# Your Q11 code here

# 12. Now ask the LLM your question from Q10: "What are some good practices for
#     parallel computing in R?" You should get an output message showing the
#     call being made to the RAG store, and the final output should include
#     some of the packages and functions discussed in Section 7.5 of the book.

# Your Q12 code here

# 13. A user may want to fact check by going to the source of knowledge. Ask the
#     LLM "Where did you get that answer from?". Does the LLM reference the
#     relevant part of the textbook?

# Your Q13 code here


