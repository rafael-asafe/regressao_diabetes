FROM python:3.14.3-slim

ENV PYTHONFAULTHANDLER=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONHASHSEED=random \
    PIP_NO_CACHE_DIR=off \
    PIP_DISABLE_PIP_VERSION_CHECK=on \
    PIP_DEFAULT_TIMEOUT=100 \
    APP_PORT=80   

COPY requirements.txt .

RUN pip install --no-cache-dir --upgrade -r requirements.txt

WORKDIR /app

# COPY pyproject.toml poetry.lock /app/

# RUN poetry install --no-root

COPY ./regressao_diabetes /app

CMD ["fastapi", "run", "main.py", "--port", "80"]
# CMD ["poetry", "run", "python", "main.py"]