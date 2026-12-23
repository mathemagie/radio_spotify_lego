#!/usr/bin/env bash
# Depuis le Mac, lancer ./radio.sh ou PI_HOST=nouvelle-adresse ./radio.sh
exec ssh -t -o ConnectTimeout=5 -o StrictHostKeyChecking=yes \
  "aurelien@${PI_HOST:-192.168.1.59}" 'exec env LEGO_RADIO_DEVICE=iPhone "$HOME/.local/bin/lego-radio"'
