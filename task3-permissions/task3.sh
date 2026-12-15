#!/usr/bin/env bash
sudo groupadd finance
sudo useradd -m technova_finance01
sudo useradd -m technova_it01
sudo mkdir -p /home/TechNova/Finance
sudo touch /home/TechNova/Finance/reports.txt
sudo chown technova_finance01 /home/TechNova/Finance/reports.txt
sudo chgrp finance /home/TechNova/Finance/reports.txt
sudo chmod 640 /home/TechNova/Finance/reports.txt
# sudo su - technova_it01
# cat /home/TechNova/Finance/reports.txt
