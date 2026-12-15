#!/usr/bin/env bash
sudo groupadd finance
sudo useradd -m technova_finance01
sudo useradd -m technova_it01
mkdir -p TechNova/Finance
touch TechNova/Finance/reports.txt
sudo chown technova_finance01 TechNova/Finance/reports.txt
sudo chgrp finance TechNova/Finance/reports.txt
sudo chmod 640 TechNova/Finance/reports.txt
# sudo su - technova_it01
# cat TechNova/Finance/reports.txt
