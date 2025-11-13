FROM python:3.9-slim
COPY hello.py /app/hello.py
WORKDIR /app
CMD ["python","hello.py"]
