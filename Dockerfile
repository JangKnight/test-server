FROM python:3.12-alpine
RUN apk add --no-cache \
    git \
    postgresql-dev \
    gcc \
    python3-dev \
    musl-dev \
    libffi-dev

WORKDIR /app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# CMD ["uvicorn", "main:app", "--reload", "--ssl-keyfile", "./localhost+3-key.pem", "--ssl-certfile", "./localhost+3.pem", "--host", "0.0.0.0", "--port", "4000"]
#CMD ["uvicorn", "main:app", "--reload", "--host", "0.0.0.0", "--port", "4000"]
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "4000"]
