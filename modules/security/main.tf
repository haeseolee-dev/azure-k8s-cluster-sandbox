## Create Network Security Groups (NSGs)

resource "azurerm_network_security_group" "jumpbox" {
  name                = "${var.jumpbox_vm_name}-nsg"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  dynamic "security_rule" {
    for_each = var.jumpbox_vm_nsg_rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }

  tags = var.common_tags
}

resource "azurerm_network_security_group" "common" {
  name                = "common-vm-nsg"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name

  dynamic "security_rule" {
    for_each = var.common_vm_nsg_rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }

  tags = var.common_tags
}


## Associate VM with NSG

resource "azurerm_network_interface_security_group_association" "jumbpox" {
  network_interface_id      = var.jumpbox_nic_id
  network_security_group_id = azurerm_network_security_group.jumpbox.id
}

resource "azurerm_network_interface_security_group_association" "controlplane" {
  network_interface_id      = var.controlplane_nic_id
  network_security_group_id = azurerm_network_security_group.common.id
}

resource "azurerm_network_interface_security_group_association" "worker1" {
  network_interface_id      = var.worker1_nic_id
  network_security_group_id = azurerm_network_security_group.common.id
}

resource "azurerm_network_interface_security_group_association" "worker2" {
  network_interface_id      = var.worker2_nic_id
  network_security_group_id = azurerm_network_security_group.common.id
}

resource "azurerm_network_interface_security_group_association" "worker3" {
  network_interface_id      = var.worker3_nic_id
  network_security_group_id = azurerm_network_security_group.common.id
}


