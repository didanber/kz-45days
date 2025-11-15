#!/bin/bash
echo "Запуск установки: $(date)"

sudo apt update
sudo apt install -y powershell azure-cli terraform ansible python3-pip git curl wget unzip

# Azure login
echo "Войди в Azure через браузер:"
az login

echo "Готово! Запусти: cd 01-EDR && ./deploy.sh"
