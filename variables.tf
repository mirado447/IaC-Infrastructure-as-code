variable "image_name" {
  description = "Image Docker à utiliser"
  type        = string
  default     = "nginx:alpine"
}

variable "container_name" {
  description = "Nom du conteneur"
  type        = string
  default     = "terraformtp"
}

variable "external_port" {
  description = "Port exposé sur la machine hôte"
  type        = number
  default     = 8000
}
