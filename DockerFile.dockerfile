FROM python:latest

WORKDIR /opt/tempconversion

RUN apt update && apt upgrade -y

COPY . .

RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 5000

CMD ["python", "/opt/tempconversion/app.py"]

