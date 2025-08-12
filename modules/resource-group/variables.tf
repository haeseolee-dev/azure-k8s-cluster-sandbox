variable "common_tags" {}

variable "resource_group_location" {
  type    = string
  default = "koreacentral"
}

variable "resource_group_name" {
  type    = string
  default = "rg-k8s-cluster-sandbox-01"
}
