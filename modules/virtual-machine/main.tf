## Create Random String

resource "random_string" "disk_random_string" {
  length = 8
  #   special = true
  #   upper   = true
  lower   = true
  numeric = true
}

## Create Public IP 

resource "azurerm_public_ip" "jumpbox_ip" {
  name                = "${var.jumpbox_vm_config.name}-ip"
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  allocation_method   = "Static"
  tags                = var.common_tags
}

## Create NIC for each VMs

resource "azurerm_network_interface" "jumpbox" {
  name                = "${var.jumpbox_vm_config.name}-nic"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.public_subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.jumpbox_ip.id

  }

  tags = var.common_tags
}

resource "azurerm_network_interface" "controlplane" {
  name                = "${var.controlplane_vm_config.name}-nic"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.private_subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.common_tags
}

resource "azurerm_network_interface" "worker1" {
  name                = "${var.worker1_vm_config.name}-nic"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.private_subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.common_tags

}

resource "azurerm_network_interface" "worker2" {
  name                = "${var.worker2_vm_name}-nic"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.private_subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.common_tags

}

resource "azurerm_network_interface" "worker3" {
  name                = "${var.worker3_vm_name}-nic"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.private_subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.common_tags
}

## Create VMs

resource "azurerm_virtual_machine" "jumpbox" {
  name                  = var.jumpbox_vm_config.name
  location              = var.resource_group_location
  resource_group_name   = var.resource_group_name
  network_interface_ids = [azurerm_network_interface.jumpbox.id]
  vm_size               = var.jumpbox_vm_config.sku

  # delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = var.jumpbox_vm_config.image.publisher
    offer     = var.jumpbox_vm_config.image.offer
    sku       = var.jumpbox_vm_config.image.sku
    version   = var.jumpbox_vm_config.image.version
  }
  storage_os_disk {
    name              = "${var.jumpbox_vm_config.name}_OsDisk_1"
    caching           = var.jumpbox_vm_config.disk.caching
    create_option     = var.jumpbox_vm_config.disk.create_option
    managed_disk_type = var.jumpbox_vm_config.disk.type
  }
  os_profile {
    computer_name  = var.jumpbox_vm_config.name
    admin_username = var.server_authentication.username
    admin_password = var.server_authentication.password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = merge(
    var.common_tags,
    var.jumpbox_vm_config.tags
  )
}

resource "azurerm_virtual_machine" "controlplane" {
  name                  = var.controlplane_vm_config.name
  location              = var.resource_group_location
  resource_group_name   = var.resource_group_name
  network_interface_ids = [azurerm_network_interface.controlplane.id]
  vm_size               = var.controlplane_vm_config.sku

  # delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = var.controlplane_vm_config.image.publisher
    offer     = var.controlplane_vm_config.image.offer
    sku       = var.controlplane_vm_config.image.sku
    version   = var.controlplane_vm_config.image.version
  }
  storage_os_disk {
    name              = "${var.controlplane_vm_config.name}_OsDisk_1"
    caching           = var.controlplane_vm_config.disk.caching
    create_option     = var.controlplane_vm_config.disk.create_option
    managed_disk_type = var.controlplane_vm_config.disk.type
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = var.server_authentication.username
    admin_password = var.server_authentication.password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = merge(
    var.common_tags,
    var.controlplane_vm_config.tags
  )
}

resource "azurerm_virtual_machine" "worker1" {
  name                  = var.worker1_vm_name
  location              = var.resource_group_location
  resource_group_name   = var.resource_group_name
  network_interface_ids = [azurerm_network_interface.worker1.id]
  vm_size               = var.controlplane_vm_config.sku

  # delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = var.workers_vm_config.image.publisher
    offer     = var.workers_vm_config.image.offer
    sku       = var.workers_vm_config.image.sku
    version   = var.workers_vm_config.image.version
  }
  storage_os_disk {
    name              = "${var.worker1_vm_name}_OsDisk_1"
    caching           = var.workers_vm_config.disk.caching
    create_option     = var.workers_vm_config.disk.create_option
    managed_disk_type = var.workers_vm_config.disk.type
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = var.server_authentication.username
    admin_password = var.server_authentication.password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = merge(
    var.common_tags,
    var.workers_vm_config.tags
  )
}

resource "azurerm_virtual_machine" "worker2" {
  name                  = var.worker2_vm_name
  location              = var.resource_group_location
  resource_group_name   = var.resource_group_name
  network_interface_ids = [azurerm_network_interface.worker2.id]
  vm_size               = var.controlplane_vm_config.sku

  # delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = var.workers_vm_config.image.publisher
    offer     = var.workers_vm_config.image.offer
    sku       = var.workers_vm_config.image.sku
    version   = var.workers_vm_config.image.version
  }
  storage_os_disk {
    name              = "${var.worker2_vm_name}_OsDisk_1"
    caching           = var.workers_vm_config.disk.caching
    create_option     = var.workers_vm_config.disk.create_option
    managed_disk_type = var.workers_vm_config.disk.type
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = var.server_authentication.username
    admin_password = var.server_authentication.password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = merge(
    var.common_tags,
    var.workers_vm_config.tags
  )
}

resource "azurerm_virtual_machine" "worker3" {
  name                  = var.worker3_vm_name
  location              = var.resource_group_location
  resource_group_name   = var.resource_group_name
  network_interface_ids = [azurerm_network_interface.worker3.id]
  vm_size               = var.controlplane_vm_config.sku

  # delete the OS disk automatically when deleting the VM
  delete_os_disk_on_termination = true

  # delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = var.workers_vm_config.image.publisher
    offer     = var.workers_vm_config.image.offer
    sku       = var.workers_vm_config.image.sku
    version   = var.workers_vm_config.image.version
  }
  storage_os_disk {
    name              = "${var.worker3_vm_name}_OsDisk_1"
    caching           = var.workers_vm_config.disk.caching
    create_option     = var.workers_vm_config.disk.create_option
    managed_disk_type = var.workers_vm_config.disk.type
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = var.server_authentication.username
    admin_password = var.server_authentication.password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = merge(
    var.common_tags,
    var.workers_vm_config.tags
  )
}
