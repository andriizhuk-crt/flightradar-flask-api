import os
import yaml
import mysql.connector

def get_db_connection():
    base_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
    config_path = os.path.join(base_dir, "config", "app.yml")

    with open(config_path, "r", encoding="utf-8") as file:
        config = yaml.safe_load(file)["mysql"]

    return mysql.connector.connect(
        host=config["host"],
        port=config["port"],
        user=config["user"],
        password=config["password"],
        database=config["database"]
    )