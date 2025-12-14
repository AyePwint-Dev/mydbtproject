import streamlit as st
import plotly.express as px
from duckdb_conn import get_connection

st.title("Service Demand Forecasting")

conn = get_connection()

df = conn.execute("""
    SELECT *
    FROM int_eq_services_demand
""").df()

fig = px.line(
    df,
    x="event_date",
    y="service_demand_score",
    title="Service Demand Score Over Time",
    markers=True
)

st.plotly_chart(fig, use_container_width=True)

st.subheader("Dataset Preview")
st.dataframe(df)
