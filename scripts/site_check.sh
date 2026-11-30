#!/bin/bash

URL="http://localhost"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$URL")

if [[ "$STATUS" =~ ^2[0-9][0-9]$ ]]; then
    echo "Website is UP. HTTP Status: $STATUS"
else
    echo "Website is DOWN. HTTP Status: $STATUS"
fi
