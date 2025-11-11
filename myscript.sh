#!/bin/bash

read -p "Старый суффикс: " old_suf
read -p "Новый суффикс: " new_suf

for file in *."$old_suf"; do
    if [[ -f "$file" ]]; then
        new_name="${file%.$old_suf}.$new_suf"
        echo "Найден: $file"
        read -p "Хотите изменить суффикс (yes/no)? " answer
        if [[ "$answer" == "yes" || "$answer" == "y" ]]; then
            mv "$file" "$new_name"
            echo "Файл переименован в $new_name"
        elif [[ "$answer" == "no" || "$answer" == "n" ]]; then
            echo "Изменения не применены"
        fi
    fi
done

for file in *; do
    if [[ -f "$file" && "$file" != *.* ]]; then
        new_name_dot="$file.$new_suf"
        echo "Найден файл без расширения: $file"
        read -p "Добавить суффикс '$new_suf' (yes/no)? " answer
        if [[ "$answer" == "yes" || "$answer" == "y" ]]; then
            mv "$file" "$new_name_dot"
            echo "Файл переименован в $new_name_dot"
        elif [[ "$answer" == "no" || "$answer" == "n" ]]; then
            echo "Изменения не применены"
        fi
    fi
done
