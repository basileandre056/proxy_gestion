#!/bin/bash
# Désactive le proxy Git (utile à la maison ou en dehors du réseau interne)
git config --global --unset http.proxy
git config --global --unset https.proxy
echo "🚫 Proxy Git désactivé"
