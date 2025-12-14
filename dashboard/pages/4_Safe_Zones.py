import streamlit as st
import plotly.express as px
from duckdb_conn import get_connection

st.title("Safe Zone Analysis")

conn = get_connection()

df = conn.execute("""
    SELECT *
    FROM int_eq_risk_zone
""").df()

top = st.slider("Show lowest-risk top locations:", 5, 50, 10)

df_safe = df.sort_values("risk_score").head(top)

fig = px.bar(
    df_safe,
    x="location",
    y="risk_score",
    title="Lowest Earthquake Risk Zones",
    color="risk_score",
    color_continuous_scale="greens"
)

st.plotly_chart(fig, use_container_width=True)

st.subheader("Dataset Preview")
st.dataframe(df_safe)
