## Inject from Root

variable "resource_group_name" {}
variable "resource_group_location" {}
variable "common_tags" {}

## Define Custom Variables

variable "virtual_network_name" {
  type    = string
  default = "vnet-k8s-cluster-sandbox-01"
}

variable "public_subnet_name" {
  type    = string
  default = "sbn-k8s-cluster-sandbox-public"
}

variable "private_subnet_name" {
  type    = string
  default = "sbn-k8s-cluster-sandbox-private"
}

variable "virtual_network_range" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "public_subnet_range" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}

variable "private_subnet_range" {
  type    = list(string)
  default = ["10.0.2.0/24"]
}
