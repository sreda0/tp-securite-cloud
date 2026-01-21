# 1. Définition du provider Azure
provider "azurerm" {
  features {}
}

# 2. Création de l'environnement Container App (Consigne 3.a)
resource "azurerm_container_app_environment" "tp1" {
  name                = "ca-env-tp1"
  location            = "West Europe"
  resource_group_name = "votre-groupe-ressources" # À adapter selon ton TP
}

# 3. Déploiement de l'application (Consigne 3)
resource "azurerm_container_app" "app_securisee" {
  name                         = "api-secret-check"
  container_app_environment_id = azurerm_container_app_environment.tp1.id
  resource_group_name          = "votre-groupe-ressources"
  revision_mode                = "Single"

  # Configuration de l'identité (Consigne 4.a)
  identity {
    type = "SystemAssigned"
  }

  template {
    container {
      name   = "api-container"
      image  = "tp1-api:latest" # L'image que tu as build avec Docker
      cpu    = 0.25             # Consigne 3.b
      memory = "0.5Gi"          # Consigne 3.b

      # Variables d'environnement (Consigne 3.c et 4.c)
      env {
        name  = "MY_SECRET"
        value = "terraform-ephemeral" # Sera remplacé par une référence Key Vault plus tard
      }
    }
  }

  # Ouverture du port (Consigne 3.d)
  ingress {
    external_enabled = true
    target_port      = 8000
    traffic_weight {
      percentage = 100
    }
  }
}

# 4. Création du Key Vault (Consigne 4.b)
resource "azurerm_key_vault" "kv" {
  name                = "kv-tp1-securite"
  location            = "West Europe"
  resource_group_name = "votre-groupe-ressources"
  tenant_id           = "7cff8eaa-92a3-41a5-92ce-6220d13f9cea" # Ton tenant CESI
  sku_name            = "standard"

  # Politique d'accès : Least Privileges (Consigne 4.b)
  access_policy {
    tenant_id = "7cff8eaa-92a3-41a5-92ce-6220d13f9cea"
    object_id = azurerm_container_app.app_securisee.identity[0].principal_id

    secret_permissions = [
      "Get", "List" # Droits restreints demandés au TP
    ]
  }
}
