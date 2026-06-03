from dotenv import load_dotenv
from querychat import QueryChat
from chatlas import ChatAuto
from pathlib import Path
import polars as pl
import matplotlib
import matplotlib.pyplot as plt
from shiny import App, render, ui

matplotlib.use("Agg")

flights = pl.read_csv(
    Path(__file__).parent / "nycflights.csv"
)

# This will load your API_KEY from a .env file
_ = load_dotenv()

# Create a chat instance using a Chatlas engine
chat_client = ChatAuto(
    provider_model="google/gemini-3-flash-preview",
)

# Create QueryChat object
qc = QueryChat(
    data_source=flights,
    table_name="flights",
    client=chat_client,
    greeting="Your data analysis is about to take off. What would you like to do today?",
    data_description=Path(__file__).parent / "flights-description.md",
    # extra_instructions = "Refer to the user as \"Captain\" if you need to call them by a name."
)

app_ui = ui.page_sidebar(
    qc.sidebar(),
    ui.card(
        ui.card_header("Flights data"),
        ui.output_data_frame("dt"),
    ),
    ui.layout_columns(
        ui.card(
            ui.card_header("Departure delays"),
            ui.output_plot("histogram", height="350px"),
            full_screen=True,
        ),
        ui.card(
            ui.card_header("Flights by departure airport"),
            ui.output_plot("bar", height="350px"),
            full_screen=True,
        ),
        col_widths=[6, 6],
    ),
)


def server(input, output, session):
    querychat_server = qc.server()

    @render.data_frame
    def dt():
        return render.DataGrid(querychat_server.df().to_pandas())

    @render.plot
    def histogram():
        df = querychat_server.df().to_pandas()
        fig, ax = plt.subplots(figsize=(6, 4))
        ax.hist(df["arr_delay"].dropna(), bins=50, edgecolor="white", linewidth=0.4)
        ax.set_xlabel("Arrival delay (minutes)")
        ax.set_ylabel("Count")
        fig.tight_layout()
        return fig

    @render.plot
    def bar():
        df = querychat_server.df().to_pandas()
        counts = df["origin"].value_counts().sort_index()
        fig, ax = plt.subplots(figsize=(6, 4))
        ax.barh(counts.index, counts.values)
        ax.set_xlabel("Number of flights")
        ax.set_ylabel("Departure airport")
        fig.tight_layout()
        return fig


app = App(app_ui, server)
