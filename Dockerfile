FROM python:3.12-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1 INTERVIEW_HUB_HOSTED=1
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# Most hosts (Render, Railway, Fly, Cloud Run) provide $PORT; default to 8501.
EXPOSE 8501
CMD ["sh", "-c", "streamlit run app.py --server.port=${PORT:-8501} --server.address=0.0.0.0"]
