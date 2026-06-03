# This is a lightly modified version of the demo application at 
# https://shiny.posit.co/py/templates/basic-chatbot/

from dotenv import load_dotenv
from chatlas import ChatAuto
from shiny.express import ui

# This will load your API_KEY from a .env file
_ = load_dotenv()

# Create a chat instance using a Chatlas engine
chat_client = ChatAuto(
    provider_model="google/gemini-2.5-flash-lite",
    system_prompt="You answer in approximately 20 words or less.",
)

# Set some Shiny page options
ui.page_opts(
    title="Chatlas in Shiny for Python",
    fillable=True,
    fillable_mobile=True,
    class_="bg-light-subtle",
)

# Initialize Shiny chat component.
# Shiny for Python has a built-in UI chat component:
# https://shiny.posit.co/py/components/display-messages/chat/
chat = ui.Chat(id="chat")

# Display the chat in a card, with welcome message
with ui.card(style="width:min(680px, 100%)", class_="mx-auto"):
    ui.card_header("Start a conversation...")
    chat.ui(
        # Initial message from chat agent:
        messages=["Hello! How can I help you today?"],
        width="100%",
    )

# Define a callback to run when the user submits a message
# Generate a response when the user submits a message
@chat.on_user_submit
async def handle_user_input(user_input: str):
    response = await chat_client.stream_async(user_input)
    await chat.append_message_stream(response)
