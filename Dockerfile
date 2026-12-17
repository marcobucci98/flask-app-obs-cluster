
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt \
 && pip install --no-cache-dir opentelemetry-distro opentelemetry-exporter-otlp \
 && opentelemetry-bootstrap -a install
COPY . .
EXPOSE 5000
# Auto-instrumentation: nessuna modifica al codice Flask
CMD ["opentelemetry-instrument", "python", "app.py"]
