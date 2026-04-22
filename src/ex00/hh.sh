#! /bin/sh
VACANCY_NAME="$1"

ENCODED_VACANCY=$(echo "$VACANCY_NAME" | sed 's/ /%20/g')

URL="https://api.hh.ru/vacancies?text=${ENCODED_VACANCY}&per_page=20"

curl -s "User-Agent: MyShellScript/1.0" "$URL" | jq '.' > hh.json