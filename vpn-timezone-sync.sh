#!/bin/bash
# vpn-timezone-sync.sh

set -e

IP_API="https://ipapi.co"

for cmd in curl timedatectl jq; do
    command -v "$cmd" &>/dev/null || { echo "Missing: $cmd"; exit 1; }
done

nmcli connection show --active | grep -qi "proton" || {
    echo "ProtonVPN not connected. Connect via GUI first."
    exit 1
}

sleep 2

RESPONSE=$(curl -s "${IP_API}/json/")
TIMEZONE=$(echo "$RESPONSE" | jq -r '.timezone')
CITY=$(echo "$RESPONSE"     | jq -r '.city')
COUNTRY=$(echo "$RESPONSE"  | jq -r '.country_name')
IP=$(echo "$RESPONSE"       | jq -r '.ip')

[[ -z "$TIMEZONE" || "$TIMEZONE" == "null" ]] && { echo "Timezone detection failed."; exit 1; }

echo "Exit node: $IP ($CITY, $COUNTRY)"
echo "Setting timezone: $TIMEZONE"

sudo timedatectl set-timezone "$TIMEZONE"

echo "Doxne: $(timedatectl | grep 'Time zone')"
