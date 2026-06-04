variable "location" {
  description = "Région Azure de déploiement. Spain Central est la région validée sur l'abonnement Student de l'école (Spain Central refuse les tailles de VM)."
  type        = string
  default     = "Spain Central"
}

variable "resource_group_name" {
  description = "Nom du groupe de ressources"
  type        = string
  default     = "rg-terraform-lab"
}

variable "vm_size" {
  description = "Taille des VM. Standard_D2s_v3 est validée en West Europe sur l'abonnement Student (les séries B y sont indisponibles)."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "admin_username" {
  description = "Nom d'utilisateur administrateur des VM Linux"
  type        = string
  default     = "azureuser"
}

variable "my_ip" {
  description = "TON adresse IP publique (celle de ton poste), utilisée pour autoriser le SSH vers le Bastion. À renseigner dans terraform.tfvars. Format : x.x.x.x"
  type        = string
}

variable "vnet_address_space" {
  description = "Espace d'adressage du VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_bastion_prefix" {
  description = "CIDR du subnet Bastion"
  type        = string
  default     = "10.0.1.0/24"
}

variable "subnet_web_prefix" {
  description = "CIDR du subnet Web"
  type        = string
  default     = "10.0.2.0/24"
}
