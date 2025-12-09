#!/bin/bash
# =============================================
# 🔁 Script de configuration automatique du proxy Git
# Basé sur la détection du proxy RIE
# =============================================

PROXY_HOST="pfrie-std.proxy.e2.rie.gouv.fr"
PROXY_PORT="8080"
PROXY_URL="http://$PROXY_HOST:$PROXY_PORT"

if ping -c 1 -W 1 $PROXY_HOST >/dev/null 2>&1 || nc -z -w1 $PROXY_HOST $PROXY_PORT >/dev/null 2>&1; then
    git config --global http.proxy "$PROXY_URL"
    git config --global https.proxy "$PROXY_URL"
    echo "✅ Git : proxy activé ($PROXY_HOST:$PROXY_PORT)"
else
    git config --global --unset http.proxy >/dev/null 2>&1
    git config --global --unset https.proxy >/dev/null 2>&1
    echo "🌍 Git : connexion directe (proxy non disponible)"
fi
