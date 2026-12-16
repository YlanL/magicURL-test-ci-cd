#!/bin/bash
# Vérifie que MagicURL répond et redémarre le conteneur sinon.
# Exemple de crontab (toutes les 5 minutes) :
#   */5 * * * * /chemin/vers/scripts/healthcheck.sh
if curl -sf http://localhost:3000 > /dev/null; then
  echo "$(date) OK" >> /var/log/magicurl.log
else
  echo "$(date) DOWN, redémarrage" >> /var/log/magicurl.log
  docker restart magicurl
fi
