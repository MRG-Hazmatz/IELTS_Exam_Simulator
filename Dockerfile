FROM python:3.12-slim
WORKDIR /app
COPY server.py app.js index.html style.css catalog.json ./
COPY papers ./papers
RUN useradd --system --uid 10001 ielts
USER ielts
ENV IELTS_CLOUD=1 PYTHONUNBUFFERED=1
CMD ["python", "server.py", "--no-browser"]
