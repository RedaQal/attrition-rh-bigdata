#!/bin/bash
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
sudo service mysql start > /dev/null 2>&1
if ss -ltn | grep -q ':9083 '; then echo "Metastore deja actif (port 9083)"; exit 0; fi
nohup $HOME/hive/bin/hive --service metastore > $HOME/metastore.log 2>&1 &
for i in $(seq 1 30); do
  if ss -ltn | grep -q ':9083 '; then echo "Metastore OK (port 9083)"; exit 0; fi
  sleep 2
done
echo "Echec du demarrage, dernieres lignes du log :"; tail -20 $HOME/metastore.log
