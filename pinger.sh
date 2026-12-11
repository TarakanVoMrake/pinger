#!/bin/bash

read -rp "Введите адресс: " adress
fails=0

while true
do
    ping_res=$(ping -c 1 "$adress")
    if [ $? -eq 0 ]; then
        fails=0
	ping_time=$(echo "$ping_res" | grep -o 'time=[0-9]*' | awk -F= '{print $2}' | sed 's/ms//')
	echo "$ping_time мс"
	if [ "$ping_time" -gt 100 ]; then
	    echo "Пинг больше 100 мс!"
	fi
    else
	((fails++))
	echo "Не удалось подлючится!"
	if [ "$fails" -ge 3 ]; then
	    echo "Уже 3 раза!"
	fi
    fi
    sleep 1
done
