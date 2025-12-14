import streamlit as st

st.set_page_config(
    page_title="Earthquake Analytics Dashboard",
    layout="wide"    
)

st.title("Earthquake Analytics Dashboard")
st.markdown("Welcome to the dashboard powered by **Python + DuckDB + dbt models**.")

st.subheader("Navigation")

st.write("Use the left sidebar to explore:")
st.write("""
- Earthquake Summary
- Most Affected Areas  
- Earthquake Frequency  
- Safe Zones  
- Service Demand  
""")
