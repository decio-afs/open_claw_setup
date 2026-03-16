#!/bin/bash
# Daily Weather Automation
# Sends weather forecast via Telegram every morning

# Configuration
WEATHER_API_KEY="${WEATHER_API_KEY:-YOUR_API_KEY}"
CITY="${WEATHER_CITY:-New York}"
TELEGRAM_BOT_TOKEN="${TELEGRAM_BOT_TOKEN:-YOUR_BOT_TOKEN}"
TELEGRAM_CHAT_ID="${TELEGRAM_CHAT_ID:-YOUR_CHAT_ID}"

# Fetch weather data
fetch_weather() {
    local city="$1"
    curl -s "https://api.openweathermap.org/data/2.5/weather?q=${city}&appid=${WEATHER_API_KEY}&units=imperial" | \
    python3 -c "
import json, sys
data = json.load(sys.stdin)
print(f\"{data['main']['temp']:.0f}°F\")
print(f\"{data['weather'][0]['description'].title()}\")
print(f\"Humidity: {data['main']['humidity']}%\")
print(f\"Wind: {data['wind']['speed']} mph\")
"
}

# Send Telegram message
send_telegram() {
    local message="$1"
    curl -s -X POST "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
        -d "chat_id=${TELEGRAM_CHAT_ID}" \
        -d "text=${message}" \
        -d "parse_mode=Markdown" > /dev/null
}

# Main execution
main() {
    echo "Fetching weather for ${CITY}..."
    
    weather_data=$(fetch_weather "$CITY")
    
    message="🌤️ *Weather Update: ${CITY}*

${weather_data}

_Have a great day!_"

    send_telegram "$message"
    echo "Weather sent successfully!"
}

main