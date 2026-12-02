
import os
import re
from pathlib import Path

import mysql.connector
import pandas as pd
from dotenv import load_dotenv


# Find the project root folder
PROJECT_ROOT = Path(__file__).resolve().parent.parent

# Load environment variables from project root
load_dotenv(PROJECT_ROOT / ".env")


def load_data():

    # Read MySQL configuration from .env
    host = os.getenv("MYSQL_HOST", "localhost")
    port = int(os.getenv("MYSQL_PORT", "3306"))
    user = os.getenv("MYSQL_USER", "root")
    password = os.getenv("MYSQL_PASSWORD")
    database = os.getenv("MYSQL_DATABASE", "bank_loan_analysis")
    table = os.getenv("MYSQL_TABLE", "bank_loan")

    if not password:
        raise ValueError("MYSQL_PASSWORD is missing from the .env file")

    # Validate table name before using it in SQL
    if not re.fullmatch(r"[A-Za-z0-9_]+", table):
        raise ValueError("Invalid MySQL table name in .env")

    connection = mysql.connector.connect(
        host=host,
        port=port,
        user=user,
        password=password,
        database=database
    )

    try:
        query = f"SELECT * FROM `{table}`"

        df = pd.read_sql(query, connection)

        return df

    finally:
        connection.close()
