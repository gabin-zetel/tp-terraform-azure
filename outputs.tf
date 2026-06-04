output "bastion_public_ip" {
  description = "IP publique du Bastion (point d'entrée SSH)"
  value       = azurerm_public_ip.bastion.ip_address
}

output "web_public_ip" {
  description = "IP publique du serveur Web (accès HTTP)"
  value       = azurerm_public_ip.web.ip_address
}

output "web_private_ip" {
  description = "IP privée du serveur Web (pour le rebond SSH depuis le Bastion)"
  value       = azurerm_network_interface.web.private_ip_address
}

output "ssh_key_path" {
  description = "Chemin de la clé privée SSH générée"
  value       = local_sensitive_file.ssh_private_key.filename
}

output "ssh_bastion_command" {
  description = "Commande pour se connecter au Bastion"
  value       = "ssh -i ssh_key.pem ${var.admin_username}@${azurerm_public_ip.bastion.ip_address}"
}

output "web_url" {
  description = "URL de l'application web"
  value       = "http://${azurerm_public_ip.web.ip_address}"
}
