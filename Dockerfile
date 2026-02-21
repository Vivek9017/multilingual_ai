FROM python:3.10-slim

RUN apt-get update && apt-get install -y curl

RUN curl -fsSL https://ollama.com/install.sh | sh

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir -r requirements.txt

RUN ollama pull phi

EXPOSE 10000

CMD ollama serve & gunicorn app:app --bind 0.0.0.0:10000