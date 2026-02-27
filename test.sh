#!/bin/bash

SC_NO="024.09.025"
LOCATION="238"
FROM="01/01/2026"
TO="2/27/2026"

START=14000
END=15000

echo "🔍 Searching consumer_id for SC: $SC_NO"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

for ID in $(seq $START $END); do
  RESPONSE=$(curl -s -X POST 'https://www.neabilling.com/viewonline/viewonlineresult/' \
    -H 'Content-Type: application/x-www-form-urlencoded' \
    --data-urlencode "NEA_location=$LOCATION" \
    --data-urlencode "sc_no=$SC_NO" \
    --data-urlencode "consumer_id=$ID" \
    --data-urlencode "Fromdatepicker=$FROM" \
    --data-urlencode "Todatepicker=$TO")

  if echo "$RESPONSE" | grep -q "Consumer Detail"; then
    echo ""
    echo "✅ FOUND! consumer_id = $ID"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Extract customer name
    NAME=$(echo "$RESPONSE" | grep -oP '(?<=Customer Name</td><td style="font-size:14px">)[^<]+')
    echo "👤 Customer Name : $NAME"
    echo "📋 SC No         : $SC_NO"
    echo "🆔 Consumer ID   : $ID"
    echo "📍 Location      : GORKHA"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    break
  else
    echo "❌ consumer_id=$ID → No Records Found"
  fi

  sleep 0.3
done