output "container_name" {
  description = "Nom du conteneur créé"
  value       = docker_container.nginx.name
}

output "url" {
  description = "Adresse du site"
  value       = "http://localhost:${var.external_port}"
}
