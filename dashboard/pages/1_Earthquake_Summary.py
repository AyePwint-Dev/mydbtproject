import streamlit as st
import pandas as pd
from duckdb_conn import get_connection

st.set_page_config(page_title="Earthquake Summary", layout="wide")

st.title("🌍 Earthquake Daily Summary")

conn = get_connection()

query = """
SELECT *
FROM eq_summary
ORDER BY day
"""

df = conn.execute(query).fetchdf()

# KPIs
col1, col2, col3 = st.columns(3)
col1.metric("Total Days", df['day'].nunique())
col2.metric("Total Earthquakes", df['event_count'].sum())
col3.metric("Avg Magnitude", round(df['avg_magnitude'].mean(), 2))

# Charts
st.subheader("Daily Earthquake Count")
st.line_chart(df.set_index("day")["event_count"])

st.subheader("Average Hours Between Earthquakes")
st.line_chart(df.set_index("day")["avg_hours_between"])

# Raw data
with st.expander("View Raw Data"):
    st.dataframe(df)
