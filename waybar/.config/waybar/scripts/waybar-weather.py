#!/usr/bin/env python3

import json
from datetime import datetime
from html import escape

import requests

WEATHER_CODES = {
    '113': '☀️',
    '116': '⛅️',
    '119': '☁️',
    '122': '☁️',
    '143': '🌫',
    '176': '🌦',
    '179': '🌧',
    '182': '🌧',
    '185': '🌧',
    '200': '⛈',
    '227': '🌨',
    '230': '❄️',
    '248': '🌫',
    '260': '🌫',
    '263': '🌦',
    '266': '🌦',
    '281': '🌧',
    '284': '🌧',
    '293': '🌦',
    '296': '🌦',
    '299': '🌧',
    '302': '🌧',
    '305': '🌧',
    '308': '🌧',
    '311': '🌧',
    '314': '🌧',
    '317': '🌧',
    '320': '🌨',
    '323': '🌨',
    '326': '🌨',
    '329': '❄️',
    '332': '❄️',
    '335': '❄️',
    '338': '❄️',
    '350': '🌧',
    '353': '🌦',
    '356': '🌧',
    '359': '🌧',
    '362': '🌧',
    '365': '🌧',
    '368': '🌨',
    '371': '❄️',
    '374': '🌧',
    '377': '🌧',
    '386': '⛈',
    '389': '🌩',
    '392': '⛈',
    '395': '❄️'
}

def icon(entry):
    return WEATHER_CODES.get(str(entry["weatherCode"]), "🌡")


def format_temp(temp):
    return f"{int(temp)}°".ljust(3)


def format_chances(hour):
    chances = {
        "chanceoffog": "Fog",
        "chanceoffrost": "Frost",
        "chanceofovercast": "Overcast",
        "chanceofrain": "Rain",
        "chanceofsnow": "Snow",
        "chanceofsunshine": "Sunshine",
        "chanceofthunder": "Thunder",
        "chanceofwindy": "Wind",
    }
    conditions = []
    for key, label in chances.items():
        value = int(hour.get(key, 0))
        if value > 0:
            conditions.append(f"{label} {value}%")
    return ", ".join(conditions)


def description(entry):
    return escape(entry["weatherDesc"][0]["value"])


def render(weather):
    current = weather["current_condition"][0]
    feels_like = int(current["FeelsLikeC"])
    lines = [
        f"<b>{description(current)} {int(current['temp_C'])}°C</b>",
        f"Feels like: {feels_like}°C",
        f"Wind: {int(current['windspeedKmph'])} km/h",
        f"Humidity: {int(current['humidity'])}%",
    ]
    now = datetime.now().hour
    for index, day in enumerate(weather["weather"]):
        label = {0: "Today, ", 1: "Tomorrow, "}.get(index, "")
        sun = day["astronomy"][0]
        lines.extend([
            "",
            f"<b>{label}{escape(day['date'])}</b>",
            f"⬆️ {int(day['maxtempC'])}° ⬇️ {int(day['mintempC'])}° "
            f"🌅 {escape(sun['sunrise'])} 🌇 {escape(sun['sunset'])}",
        ])
        for hour in day["hourly"]:
            time = int(hour["time"]) // 100
            if index == 0 and time < now - 2:
                continue
            chances = format_chances(hour)
            lines.append(
                f"{time:02d} {icon(hour)} {format_temp(hour['FeelsLikeC'])} "
                f"{description(hour)}" + (f", {chances}" if chances else "")
            )
    return {
        "text": f"{icon(current)} {feels_like}°C",
        "tooltip": "\n".join(lines),
    }


def main():
    try:
        response = requests.get("https://wttr.in/?format=j1", timeout=(3, 5))
        response.raise_for_status()
        data = render(response.json())
    except (
        requests.RequestException,
        ValueError,
        KeyError,
        IndexError,
        TypeError,
        AttributeError,
        OverflowError,
    ):
        data = {
            "text": "🌡 —",
            "tooltip": "Weather unavailable",
            "class": "offline",
        }
    print(json.dumps(data, ensure_ascii=False))


if __name__ == "__main__":
    main()
