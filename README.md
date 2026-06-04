# TP Terraform — Bastion + Serveur Web sur Azure

Déploiement d'une architecture sécurisée sur Azure avec Terraform :
un **Bastion** (point d'entrée d'administration) et un **serveur Web** Nginx,
avec séparation des flux d'administration et applicatifs.

## Architecture

```
Internet
  │
  ├── SSH (22) ──> Bastion VM  (subnet 10.0.1.0/24, IP publique)
  │                   │
  │                   └── SSH (22) ──> Web VM  (subnet 10.0.2.0/24)
  │
  └── HTTP (80) ─────────────────────> Web VM  (IP publique)
```

- Le serveur Web n'est **administrable qu'en SSH depuis le subnet Bastion** (pas depuis Internet).
- Le Bastion n'accepte le SSH que **depuis l'IP publique de l'admin**.
- L'application web reste **accessible en HTTP depuis Internet**.

## Ressources créées

1 Resource Group · 1 VNet · 2 subnets · 2 NSG · 2 IP publiques · 2 NIC · 2 VM Linux (Ubuntu 22.04).

## Prérequis

- Un compte Azure (testé sur abonnement Azure for Students).
- Azure CLI (`az login`) ou Azure Cloud Shell.
- Terraform >= 1.3.

## Utilisation

```bash
# 1. Authentification Azure
az login

# 2. Renseigner son IP publique
#    Éditer terraform.tfvars -> my_ip = "x.x.x.x"

# 3. Déploiement
terraform init
terraform plan
terraform apply

# 4. Récupérer les sorties (IP, URL, commande SSH)
terraform output
```

## Connexion

```bash
# Accès au Bastion
ssh -i ssh_key.pem azureuser@<bastion_public_ip>

# Rebond vers le serveur Web (depuis le Bastion)
ssh azureuser@<web_private_ip>
```

## Nettoyage

```bash
terraform destroy
```

## Notes

- Région : **West Europe** (France Central refuse les tailles de VM sur l'abonnement Student de l'école).
- Taille VM : **Standard_D2s_v3** (séries B indisponibles dans cette région/abonnement).
- La clé SSH est générée par Terraform et **ne doit jamais être poussée** sur le repo (voir `.gitignore`).
