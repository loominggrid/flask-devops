FROM python:3.11

WORKDIR /app

COPY . .

RUN pip install flask gunicorn


CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:5000", "app:app"]
