# База данных

Эта папка содержит базу данных для Telegram Mini Market.

## Важно: скопируйте файл базы данных

Файл `telegram_channels.db` необходимо скопировать вручную из папки:
```
C:\Users\Nil\PycharmProjects\dataBaseMRKT\telegram_channels.db
```
в эту папку:
```
C:\Users\Nil\OneDrive\Desktop\миниапп\telegram-minimarket-main\database\
```

## Содержимое

- `telegram_channels.db` — SQLite база данных с каналами (скопируйте вручную)
- `mainbd.py` — Python-скрипт для работы с базой (добавление, редактирование каналов)

## Запуск приложения

После копирования базы данных выполните:
```bash
npm install
npm run dev
```
