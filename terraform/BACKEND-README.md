Azure CLI:

az group create --name tfstate-rg --location eastus
az storage account create --name tfstateaccount --resource-group tfstate-rg
az storage container create --name tfstate --account-name tfstateaccount

Could be created manually as well.
