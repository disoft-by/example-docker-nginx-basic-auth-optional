#!/bin/sh
HTPASSWD_FILE="/etc/nginx/.htpasswd"

# Создаем пустой файл с настройками авторизации
echo "" > "$BASIC_AUTH_CONF_FILE"

if [ "$BASIC_AUTH" -eq 1 ]; then
    echo "Basic auth enabled: creating .htpasswd file"
    # Генерируем .htpasswd файл
    htpasswd -cb -B $HTPASSWD_FILE "$BASIC_AUTH_USER" "$BASIC_AUTH_PASSWORD"

    # Записываем в конфиг параметры для авторизации
    echo 'auth_basic "Restricted Access";' >> "$BASIC_AUTH_CONF_FILE"
    echo "auth_basic_user_file $HTPASSWD_FILE;" >> "$BASIC_AUTH_CONF_FILE"
fi