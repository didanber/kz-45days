#!/bin/bash
RG="kz-bootcamp-rg"
LOC="eastus"

az group create --name $RG --location $LOC

az vm create --resource-group $RG --name win10-kz-01 --image Win10 --admin-username neoline --admin-password 'TempP@ss123!' --size Standard_B1s --public-ip-sku Standard

echo "VM запущена! RDP IP:"
az vm show -d -g $RG -n win10-kz-01 --query publicIps -o tsv
