FROM python:3.12-slim
RUN apt-get update && apt-get install -y ffmpeg unzip
COPY reeldabba.zip .
RUN unzip reeldabba.zip && pip install --no-cache-dir -r reeldabba/requirements.txt
WORKDIR /reeldabba
CMD gunicorn -w 1 --threads 8 --timeout 180 -b 0.0.0.0:${PORT:-5000} app:app
