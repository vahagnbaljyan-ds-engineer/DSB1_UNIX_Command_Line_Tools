#!/bin/sh

# Проверяем, что аргумент передан
if [ $# -eq 0 ]; then
    echo "Ошибка: не указано название вакансии"
    echo "Использование: $0 <название_вакансии>"
    exit 1
fi

# Заменяем пробелы на %20 для URL
VACANCY=$(echo "$1" | sed 's/ /%20/g')

# Загружаем информацию о первых 20 вакансиях через Remotive API
# Remotive API возвращает все вакансии сразу, поэтому берем первые 20
curl -s "https://remotive.com/api/remote-jobs?search=$VACANCY&limit=20" -o test.json

# Проверяем успешность загрузки
if [ $? -eq 0 ] && [ -s test.json ]; then
    echo "Результат сохранен в test.json"
    # Показываем количество найденных вакансий (если есть поле jobs)
    COUNT=$(grep -o '"job_id"' test.json | wc -l)
    echo "Найдено вакансий: $COUNT"
else
    echo "Ошибка при загрузке данных"
    exit 1
fi