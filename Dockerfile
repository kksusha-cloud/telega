FROM python:3.12-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY agent.py .
COPY cron_tasks.sh .
RUN chmod +x cron_tasks.sh

RUN apt-get update && apt-get install -y cron && rm -rf /var/lib/apt/lists/*

COPY crontab.txt /etc/cron.d/agent-cron
RUN chmod 0644 /etc/cron.d/agent-cron && crontab /etc/cron.d/agent-cron

CMD ["cron", "-f"]
