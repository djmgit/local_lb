FROM python:3.10-bookworm

WORKDIR /app

COPY ./app.py ./app.py

RUN apt update && \
    pip3 install flask==2.0.0 Werkzeug==2.3.8

CMD ["python3", "app.py"]
