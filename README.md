# knowURsoil - GSC Soil Analyzer

## Overview

GSC Soil Analyzer is a web application developed for the Google Developers Solution Challenge 2024. It leverages advanced machine learning algorithms to analyze soil properties and provides personalized crop recommendations.
[video demonstration](https://www.youtube.com/watch?v=3tznko79Zxw)

## Features

- **Soil Analysis**: Utilizes machine learning to assess soil quality.
- **Crop Recommendations**: Offers tailored crop suggestions based on soil data.

## Run it yourself

You need Python 3.9 to 3.11, a Postgres database and two free API keys. The Raspberry Pi sensor is optional: you can also upload a photo of the soil or type the values in.

### 1. Get the code and install it

```bash
git clone https://github.com/bhavya-chanana/gsc-soilanalyzer.git
cd gsc-soilanalyzer
python3 -m venv .venv
source .venv/bin/activate        # on Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

### 2. Get a database and two keys

| Value in `.env` | What it's for | Where to get it |
|---|---|---|
| `DATABASE_URL` | Accounts and soil readings | A Postgres database, for example a free project on [Neon](https://neon.com). Copy its connection string. |
| `VISUALCROSSING_API_KEY` | Local weather for the next 30 days | The account page on [Visual Crossing](https://www.visualcrossing.com/account) |
| `GEMINI_API_KEY` | The chatbot | [Google AI Studio](https://aistudio.google.com/api-keys) |

### 3. Put them in a `.env` file

```bash
cp .env.example .env
```

Open `.env` and replace the placeholders with your own values. Git ignores this file, so your keys stay on your machine.

### 4. Create the tables

```bash
psql "your-connection-string" -f schema.sql
```

Without `psql`, paste the contents of [`schema.sql`](schema.sql) into your database's SQL editor. It makes two tables: `auth` for accounts and `npk` for soil readings.

### 5. Start the app

```bash
streamlit run app.py
```

It opens at http://localhost:8501. Create an account in the sidebar, then choose **Crop Recommendation** or the chatbot. Allow location access when the browser asks, because the weather depends on it.

Use a throwaway password: this is a demo, and it stores passwords as plain text.

### Optional: the Raspberry Pi sensor

To send readings from a Raspberry Pi 4 with a TCS3200 color sensor and a DHT11 sensor, set up the [client app](https://github.com/bhavya-chanana/gsc-client-side-knowURsoil) with the same `DATABASE_URL`. Then choose **Get User from Sensor** in this app.

### Good to know

- The weather lookup adds "TN, IN" (Tamil Nadu, India) to the city name. For other places, change it in `get_weather` in `functions.py`.
- The chatbot uses `gemini-flash-latest`. To use another model, set `GEMINI_MODEL` in `.env`.
- The trained model is already in `models/`. To train it again, run `python cropRecommend.py`.

## File Structure

- `app.py`: The main Streamlit application script.
- `Recommendation.py`: Script for generating crop recommendations.
- `cropRecommend.py`: Handles the model training for crop recommendations.
- `functions.py`: Contains helper functions used across the application.
- `config.py`: Reads the keys from `.env`.
- `models`: Stores the trained machine learning models.
- `data`: Contains datasets and data-related resources.
- `static`: Holds static files like images and CSS.
- `.env.example`: Template for your own `.env` file.
- `schema.sql`: Creates the database tables.
- `.gitignore`, `.gcloudignore`: Configuration files for Git and Google Cloud.
- `requirements.txt`: Lists all Python dependencies.
- `app.yaml`: Google App Engine settings from 2024, not used by the steps above.

## Dataset

The project utilizes the [Crop Recommendation Dataset](https://www.kaggle.com/datasets/atharvaingle/crop-recommendation-dataset) from Kaggle.

## Contributing

We welcome contributions. Please follow these steps:

1. Fork the repository.
2. Create a new branch (`git checkout -b feature-branch`).
3. Make your changes.
4. Commit (`git commit -am 'Add some feature'`).
5. Push to the branch (`git push origin feature-branch`).
6. Create a Pull Request.

## License

[Specify the license, if applicable]

## Acknowledgments

- Google Developers Solution Challenge 2024
- Contributors and maintainers of this project
- Bhavya Chanana - https://www.linkedin.com/in/bhavya-chanana/ - https://github.com/bhavya-chanana
- Dennis Sagayanathan - https://www.linkedin.com/in/d3n/ - https://github.com/denxxs
