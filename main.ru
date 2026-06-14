import telebot
from telebot import types

# Твой НОВЫЙ актуальный токен бота
TOKEN = '8918772900:AAEa2KADxJYqL_JVk676s-lYF0G0ZYhbz4c'
bot = telebot.TeleBot(TOKEN)

# База данных с нормальными кнопками геймпада
fatalities_data = {
    "Johnny Cage (Джонни Кейдж)": {
        "Фаталити 1 (Близко)": {
            "PS": "👉 👈 👇 ТРЕУГОЛЬНИК",
            "Xbox": "👉 👈 👇 Y"
        },
        "Фаталити 2 (Средняя)": {
            "PS": "👉 👇 👉 КРУГ",
            "Xbox": "👉 👇 👉 B"
        }
    },
    "Scorpion (Скорпион)": {
        "Фаталити 1 (Средняя)": {
            "PS": "👇 👉 👈 ТРЕУГОЛЬНИК",
            "Xbox": "👇 👉 👈 Y"
        },
        "Фаталити 2 (Средняя)": {
            "PS": "👉 👇 👇 КРУГ",
            "Xbox": "👉 👇 👇 B"
        }
    },
    "Sub-Zero (Саб-Зиро)": {
        "Фаталити 1 (Средняя)": {
            "PS": "👉 👇 👇 ТРЕУГОЛЬНИК",
            "Xbox": "👉 👇 👇 Y"
        },
        "Фаталити 2 (Близко)": {
            "PS": "👉 👈 👇 КРУГ",
            "Xbox": "👉 👈 👇 B"
        }
    },
    "Liu Kang (Лю Кан)": {
        "Фаталити 1 (Близко)": {
            "PS": "👇 👉 👈 КРУГ",
            "Xbox": "👇 👉 👈 B"
        },
        "Фаталити 2 (Средняя)": {
            "PS": "👈 👉 👇 КРЕСТИК",
            "Xbox": "👈 👉 👇 A"
        }
    },
    "Raiden (Рейден)": {
        "Фаталити 1 (Средняя)": {
            "PS": "👇 👉 👈 КВАДРАТ",
            "Xbox": "👇 👉 👈 X"
        },
        "Фаталити 2 (Далеко)": {
            "PS": "👇 👈 👉 КВАДРАТ",
            "Xbox": "👇 👈 👉 X"
        }
    },
    "Mileena (Милина)": {
        "Фаталити 1 (Близко)": {
            "PS": "👉 👇 👇 КРЕСТИК",
            "Xbox": "👉 👇 👇 A"
        },
        "Фаталити 2 (Средняя)": {
            "PS": "👇 👉 👈 ТРЕУГОЛЬНИК",
            "Xbox": "👇 👉 👈 Y"
        }
    },
    "Kitana (Китана)": {
        "Фаталити 1 (Средняя)": {
            "PS": "👇 👉 👇 КРУГ",
            "Xbox": "👇 👉 👇 B"
        },
        "Фаталити 2 (Средняя)": {
            "PS": "👇 👇 👈 КРУГ",
            "Xbox": "👇 👇 👈 B"
        }
    },
    "Baraka (Барака)": {
        "Фаталити 1 (Близко)": {
            "PS": "👈 👉 👇 КВАДРАТ",
            "Xbox": "👈 👉 👇 X"
        },
        "Фаталити 2 (Средняя)": {
            "PS": "👉 👈 👇 КРУГ",
            "Xbox": "👉 👈 👇 B"
        }
    }
}

user_platforms = {}

@bot.message_handler(commands=['start'])
def start_cmd(message):
    markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    btn_ps = types.KeyboardButton("🎮 PlayStation")
    btn_xbox = types.KeyboardButton("🟢 Xbox")
    markup.add(btn_ps, btn_xbox)
    
    bot.send_message(
        message.chat.id,
        "🐉 **MK1 FATALITY HELPER** 🐉\n\nВыбери консоль, на которой играешь:",
        reply_markup=markup,
        parse_mode="Markdown"
    )

@bot.message_handler(content_types=['text'])
def handle_menu(message):
    chat_id = message.chat.id
    text = message.text

    if text in ["🎮 PlayStation", "🟢 Xbox"]:
        user_platforms[chat_id] = "PS" if "PlayStation" in text else "Xbox"
        
        markup = types.ReplyKeyboardMarkup(resize_keyboard=True, row_width=2)
        buttons = [types.KeyboardButton(name) for name in fatalities_data.keys()]
        btn_back = types.KeyboardButton("🔙 Сменить платформу")
        markup.add(*buttons)
        markup.add(btn_back)
        
        bot.send_message(
            chat_id, 
            f"✅ Выбрана платформа: **{text}**\n\nВыбери бойца:", 
            reply_markup=markup,
            parse_mode="Markdown"
        )
        
    elif text == "🔙 Сменить платформу":
        start_cmd(message)
        
    elif text in fatalities_data:
        platform = user_platforms.get(chat_id, "PS")
        platform_name = "PlayStation" if platform == "PS" else "Xbox"
        
        character_info = fatalities_data[text]
        
        response = f"🩸 **ФАТАЛИТИ ДЛЯ {text.upper()}** 🩸\n"
        response += f"🎮 Консоль: `{platform_name}`\n"
        response += "━━━━━━━━━━━━━━━━━━━━\n\n"
        
        for fatality_name, platforms_keys in character_info.items():
            keys = platforms_keys[platform]
            response += f"💀 **{fatality_name}**\n🔹 Кнопки: `{keys}`\n\n"
            
        bot.send_message(chat_id, response, parse_mode="Markdown")
    else:
        bot.send_message(chat_id, "⚠️ Нажми на кнопку на экране.")

print("🚀 БОТ ОБНОВЛЕН И ЗАПУЩЕН НА НОВОМ ТОКЕНЕ!")
bot.polling(none_stop=True)
                   
