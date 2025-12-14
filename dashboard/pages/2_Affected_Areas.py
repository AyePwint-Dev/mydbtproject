import streamlit as st
import plotly.express as px
from duckdb_conn import get_connection

st.title("Most Affected Earthquake Areas")

conn = get_connection()

df = conn.execute("""
    SELECT *
    FROM int_eq_location_stats
""").df()

top = st.slider("Top locations:", 5, 50, 10)

df_top = df.sort_values("total_events", ascending=False).head(top)

fig = px.bar(df_top, x="location", y="total_events",
             title=f"Top {top} Most Affected Locations",
             color="avg_magnitude")

st.plotly_chart(fig, use_container_width=True)

st.subheader("Dataset Preview")
st.dataframe(df_top)
