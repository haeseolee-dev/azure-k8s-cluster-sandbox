## Inject from Root

variable "resource_group_name" {}
variable "resource_group_location" {}
variable "public_subnet_id" {}
variable "private_subnet_id" {}
variable "common_tags" {}


## Define Custom Variables

variable "jumpbox_vm_config" {
  type = object({
    name = string
    sku  = string
    disk = object({
      caching       = string
      create_option = string
      type          = string
    })
    image = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    tags = object({})
  })
  default = {
    name = "vm-az01-jumpbox-01"
    sku  = "Standard_D2s_v3" # 2 vCPU, 8GB RAM
    ## 할당량 제한으로 다른 sku 사용...
    # sku  = "Standard_D4s_v3" ## 4 vCPU, 16 RAM
    #   sku   = "Standard_E2as_v4"                     ## 2 vCPU, 16 RAM (32 SCSI)
    #   sku   = "Standard_kE2ds_v4"                     ## 2 vCPU, 16 RAM (75 SCSI)
    disk = {
      caching       = "ReadWrite"
      create_option = "FromImage"
      type          = "Standard_LRS"
    }
    image = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    tags = {
      usage = "jumpbox"
    }
  }
}

variable "controlplane_vm_config" {
  type = object({
    name = string
    sku  = string
    disk = object({
      caching       = string
      create_option = string
      type          = string
    })
    image = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    tags = object({})
  })
  default = {
    name = "vm-az01-controlplane-01"
    sku  = "Standard_D2s_v3" ## 2 vCPU, 8 RAM (16 SCSI)
    #   sku   = "Standard_D2ads_v5"                     ## 2 vCPU, 8 RAM (75 SCSI)
    disk = {
      caching       = "ReadWrite"
      create_option = "FromImage"
      type          = "Standard_LRS"
    }
    image = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    tags = {
      usage = "controlplane"
    }
  }
}

variable "worker1_vm_config" {
  type = object({
    name = string
    sku  = string
    disk = object({
      caching       = string
      create_option = string
      type          = string
    })
    image = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    tags = object({})
  })
  default = {
    name = "vm-az01-worker-01"
    sku  = "Standard_B2s" ## 2 vCPU, 4 RAM (8 SCSI)
    disk = {
      caching       = "ReadWrite"
      create_option = "FromImage"
      type          = "Standard_LRS"
    }
    image = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    tags = {
      usage = "worker"
    }
  }
}

variable "workers_vm_config" {
  type = object({
    sku = string
    disk = object({
      caching       = string
      create_option = string
      type          = string
    })
    image = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    tags = object({})
  })

  default = {
    sku = "Standard_B2s" ## 2 vCPU, 4 RAM (8 SCSI)
    disk = {
      caching       = "ReadWrite"
      create_option = "FromImage"
      type          = "Standard_LRS"
    }
    image = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    tags = {
      usage = "worker"
    }
  }
}

variable "worker1_vm_name" {
  default = "vm-az01-worker-01"
}

variable "worker2_vm_name" {
  default = "vm-az01-worker-02"
}

variable "worker3_vm_name" {
  default = "vm-az01-worker-03"
}

variable "server_authentication" {
  type = object({
    username = string
    password = string
  })
  default = {
    username = "adminuser"
    password = "adminpass123!"
  }
}
