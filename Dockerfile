FROM node:20-slim

RUN apt-get update && apt-get install -y curl bash && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code

WORKDIR /app
COPY run_task.sh .
RUN chmod +x run_task.sh

CMD ["sleep", "infinity"]
