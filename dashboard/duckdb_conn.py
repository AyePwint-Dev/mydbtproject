import duckdb
import os

def get_connection():
    db_path = os.path.join(os.path.dirname(__file__), "..", "data", "duckdb.db")
    db_path = os.path.abspath(db_path)
    return duckdb.connect(db_path)
