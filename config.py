"""Reads the app's keys from the .env file. Copy .env.example to .env and fill it in; never commit .env."""
import os

from dotenv import load_dotenv

load_dotenv()

database_url = os.getenv("DATABASE_URL")
visualcrossing_api_key = os.getenv("VISUALCROSSING_API_KEY")
gemini_api_key = os.getenv("GEMINI_API_KEY")
gemini_model = os.getenv("GEMINI_MODEL", "gemini-flash-latest")
