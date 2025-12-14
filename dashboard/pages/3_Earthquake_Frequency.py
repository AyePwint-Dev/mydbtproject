import streamlit as st
import pandas as pd
import plotly.express as px
from duckdb_conn import get_connection

st.title("Earthquake Frequency Over Time")

conn = get_connection()

df = conn.execute("""
    SELECT *
    FROM int_eq_daily_counts
""").df()

# Date filter
start, end = st.date_input(
    "Select date range:",
    [df["event_date"].min(), df["event_date"].max()]
)

df_filtered = df[(df["event_date"] >= pd.to_datetime(start)) &
                 (df["event_date"] <= pd.to_datetime(end))]

fig = px.line(df_filtered, x='event_date', y='eq_count',
              title="Daily Earthquake Count",
              markers=True)

st.plotly_chart(fig, use_container_width=True)

st.subheader("Dataset Preview")
st.dataframe(df_filtered)
