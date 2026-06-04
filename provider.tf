provider "azurerm" {
  features {}

  # L'authentification se fait via Azure CLI (az login).
  # Aucune clé secrète n'est stockée dans le code.
}
