FROM python:3.8-slim

WORKDIR /app

COPY ./regressao_diabetes /app

CMD ["python", "app.py"]