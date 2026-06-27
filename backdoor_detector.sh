#!/bin/bash

cd /home/sandaruwan/zenith_workspace/terminal_for_dulain/week_01/day_05/

echo "[|=|==|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=]"
echo "[===================== ALOKA SYNDICATE BACKDOOR DETECTOR ===============]"
echo "[|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|=|]"

echo ""
echo ""

BACKDOOR_FOUNDS=0
TARGET_FILE="passwd"

if [ ! -f "$TARGET_FILE" ]; then
	echo "[!!!] $TARGET_FILE file Not Found, Please make $TARGET_FILE [!!!]"
	exit 1
fi

echo "Scanning the $TARGET_FILE for a unauthorized UI accounts..."
echo "-----------------------------------------------------------"

echo ""
echo ""

while IFS=":"  read -r uname password uid gid info dpath shell; do
	if [ "$uid" == "0" ] && [ "$uname" != "root" ]; then
		echo "         🚨🚨🚨 [CRITICAL WARNING] 🚨🚨🚨"
		echo "          {Backdoor Account Detected}"
		echo "                  User:      | $uname |"
		echo "                  Has UID:   | 0 |"

		echo "[$(date)] Unauthorized root access account found $uname" >> backdoor_alerts.log

		((BACKDOOR_FOUNDS+=1))

	fi
done < "$TARGET_FILE"

if [ "$BACKDOOR_FOUNDS" -eq 0 ]; then
    echo -e "\e[32m✅ [SUCCESS] Scan finished. $BACKDOOR_FOUNDS backdoor accounts detected. System secure!\e[0m"

else
    echo -e "\e[31m⚠️ [WARNING] Scan finished. Critical accounts detected! Check backdoor_alerts.log\e[0m"

fi

echo "=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-==-=-=-=-=-=-=-=-=-=-=-=-=-=-="
