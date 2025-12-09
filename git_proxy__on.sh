#!/bin/bash
# Active le proxy Git pour le réseau du ministère
git config --global http.proxy http://pfrie-std.proxy.e2.rie.gouv.fr:8080
git config --global https.proxy http://pfrie-std.proxy.e2.rie.gouv.fr:8080
echo "✅ Proxy Git activé"
