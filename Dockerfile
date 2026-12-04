FROM python:3.14-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /srv
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app ./app
# Run as an unprivileged user; it owns data/ for the SQLite archive (demo/live modes)
RUN useradd --create-home --uid 10001 app && mkdir -p data && chown app data
USER app
# Listens on $PORT, 8080 by default. EXPOSE tells AWS Elastic Beanstalk which port to route to.
EXPOSE 8080
CMD exec uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8080} --proxy-headers
