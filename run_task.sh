#!/bin/bash
# Запускает claude с задачей и отправляет результат в Telegram

TELEGRAM_TOKEN="8787883732:AAEFmMWZ-obKxoNosOpUJoR5dsyjqYakwdc"
TELEGRAM_CHAT_ID="235577149"
TASK="${1:-Напиши короткий тестовый отчёт}"

send_telegram() {
  local text="$1"
  curl -s "https://api.telegram.org/bot${TELEGRAM_TOKEN}/sendMessage" \
    -d "chat_id=${TELEGRAM_CHAT_ID}" \
    --data-urlencode "text=${text}" \
    -d "parse_mode=Markdown" > /dev/null
}

send_telegram "🚀 Начинаю задачу: ${TASK}"

RESULT=$(claude --dangerously-skip-permissions -p "${TASK}" 2>&1)

if [ $? -eq 0 ]; then
  # Telegram лимит 4096 символов — обрезаем если длиннее
  TRIMMED=$(echo "$RESULT" | head -c 3900)
  send_telegram "✅ Готово:\n\n${TRIMMED}"
else
  send_telegram "❌ Ошибка при выполнении задачи:\n${RESULT}"
fi
