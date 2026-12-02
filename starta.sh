#!/bin/bash
# starta.sh – gör så att mobilen kan öppna Spelhallen när den är på samma wifi som datorn.
cd "$(dirname "$0")"
IP=$(hostname -I | awk '{print $1}')
echo "Öppna på mobilen:  http://$IP:8089"
echo "(Stäng med Ctrl+C)"
python3 -m http.server 8089 --bind 0.0.0.0
