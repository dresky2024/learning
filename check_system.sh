#!/bin/bash

# 1. Создаем папку reports, если её еще нет
mkdir -p reports

# 2. Создаем переменную с текущей датой для названия файла
FILENAME="reports/report_$(date +%Y-%m-%d).txt"

# 3. Начинаем записывать данные в файл
echo "--- ОТЧЕТ О СИСТЕМЕ ОТ $(date) ---" > $FILENAME

echo -e "\n1. Свободная память:" >> $FILENAME
free -h >> $FILENAME

echo -e "\n2. ТОП-5 процессов по потреблению памяти:" >> $FILENAME
# ps aux выводит процессы, --sort=-%mem сортирует, head берет первые 6 строк (заголовок + 5 процессов)
ps aux --sort=-%mem | head -n 6 >> $FILENAME

# 4. Выводим сообщение в консоль, что всё готово
echo "Готово! Отчет сохранен в файл: $FILENAME"
