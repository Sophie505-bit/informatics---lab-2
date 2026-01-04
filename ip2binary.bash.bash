#!/bin/bash

# Проверка наличия аргумента
if [ $# -ne 1 ]; then
    echo "Ошибка: Необходимо указать IPv4-адрес"
    echo "Пример использования: $0 192.168.1.1"
    exit 1
fi

# Проверка формата IP-адреса
if ! [[ "$1" =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
    echo "Ошибка: Неверный формат IPv4-адреса"
    exit 1
fi

# Разбиваем IP на октеты
IFS="." read -ra octets <<< "$1"

binary_ip=""
for octet in "${octets[@]}"; do
    # Проверка диапазона октета
    if [ "$octet" -lt 0 ] || [ "$octet" -gt 255 ]; then
        echo "Ошибка: Октет $octet вне диапазона 0-255"
        exit 1
    fi
    # Конвертация в двоичный формат
    binary=$(echo "obase=2; $octet" | bc)
    # Дополнение нулями до 8 бит
    padded_binary=$(printf "%08d" "$binary")
    binary_ip+="$padded_binary."
done

# Удаляем последнюю точку
binary_ip=${binary_ip%.}

# Вывод результата
echo "Десятичный IP: $1"
echo "Двоичный IP: $binary_ip"