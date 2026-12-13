param([string]$SubscriptionId)
if ($SubscriptionId) { az account set --subscription $SubscriptionId }
az role assignment list --all --query "[?roleDefinitionName=='Owner' || roleDefinitionName=='Contributor'].{Principal:principalName, Role:roleDefinitionName, Scope:scope}" -o table
