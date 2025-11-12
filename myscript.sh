#!/bin/bash

read -p "Старый суффикс: " old_suf
read -p "Новый суффикс: " new_suf

for file in *."$old_suf"; do	#Цикл for для всех файлов с точкой в текущей директории
    if [[ -f "$file" ]]; then	#Проверка на то что файл истенный, а не дирректория, симлинк и тд
        new_name="${file%.$old_suf}.$new_suf"	# %. - удаление самой короткой части с конца файла, а так-же приобразование имени
        echo "Найден: $file"
        read -p "Хотите изменить суффикс (yes/no)? " answer	#Присвоение параметра answer через ответ пользователя
        if [[ "$answer" == "yes" || "$answer" == "y" ]]; then	#Условие при ответе "yes"
            mv "$file" "$new_name"				#Переименование файла с помощью подстановок
            echo "Файл переименован в $new_name"
        elif [[ "$answer" == "no" || "$answer" == "n" ]]; then	#Условие при ответе "no"
            echo "Изменения не применены"
        fi
    fi
done

for file in *; do	#Цикл for для всех файлов в директории
    if [[ -f "$file" && "$file" != *.* ]]; then		#Условие:"Если файл является файлом И файл не имеет точки"
        new_name_dot="$file.$new_suf"	#Приобразование нового имени файла
        echo "Найден файл без расширения: $file"
        read -p "Добавить суффикс '$new_suf' (yes/no)? " answer		#Присвоение параметра answer для этого цикла
        if [[ "$answer" == "yes" || "$answer" == "y" ]]; then
            mv "$file" "$new_name_dot"
            echo "Файл переименован в $new_name_dot"
        elif [[ "$answer" == "no" || "$answer" == "n" ]]; then
            echo "Изменения не применены"
        fi
    fi
done
