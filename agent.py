import os
import sys
import anthropic
import requests

TELEGRAM_TOKEN = os.environ["TELEGRAM_TOKEN"]
TELEGRAM_CHAT_ID = os.environ["TELEGRAM_CHAT_ID"]
ANTHROPIC_API_KEY = os.environ["ANTHROPIC_API_KEY"]

def send_telegram(text):
    url = f"https://api.telegram.org/bot{TELEGRAM_TOKEN}/sendMessage"
    requests.post(url, data={"chat_id": TELEGRAM_CHAT_ID, "text": text[:4096]})

def run_task(task):
    client = anthropic.Anthropic(api_key=ANTHROPIC_API_KEY)
    message = client.messages.create(
        model="claude-sonnet-4-6",
        max_tokens=2048,
        messages=[{"role": "user", "content": task}]
    )
    return message.content[0].text

if __name__ == "__main__":
    task = sys.argv[1] if len(sys.argv) > 1 else "Напиши короткий тестовый отчёт"
    send_telegram(f"🚀 Начинаю: {task}")
    try:
        result = run_task(task)
        send_telegram(f"✅ Готово:\n\n{result}")
    except Exception as e:
        send_telegram(f"❌ Ошибка: {e}")
