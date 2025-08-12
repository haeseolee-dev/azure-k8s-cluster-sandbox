## jumpbox ========================================================

output "jumpbox_vm_name" {
  value = azurerm_virtual_machine.jumpbox.name
}

output "jumbpox_vm_public_ip" {
  value = azurerm_public_ip.jumpbox_ip.ip_address
}

output "jumpbox_vm_private_ip" {
  value = azurerm_network_interface.jumpbox.private_ip_address
}

output "jumpbox_nic_id" {
  value = azurerm_network_interface.jumpbox.id
}

## controlplane ===================================================

output "controlplane_vm_name" {
  value = azurerm_virtual_machine.controlplane.name
}

output "controlplane_vm_private_ip" {
  value = azurerm_network_interface.controlplane.private_ip_address
}

output "controlplane_nic_id" {
  value = azurerm_network_interface.controlplane.id
}


## worker1 ========================================================

output "worker1_vm_name" {
  value = azurerm_virtual_machine.worker1.name
}

output "worker1_vm_private_ip" {
  value = azurerm_network_interface.worker1.private_ip_address
}

output "worker1_nic_id" {
  value = azurerm_network_interface.worker1.id
}

## worker2 ========================================================

output "worker2_vm_name" {
  value = azurerm_virtual_machine.worker2.name
}

output "worker2_vm_private_ip" {
  value = azurerm_network_interface.worker2.private_ip_address
}

output "worker2_nic_id" {
  value = azurerm_network_interface.worker2.id
}

## worker3 ========================================================

output "worker3_vm_name" {
  value = azurerm_virtual_machine.worker3.name
}

output "worker3_vm_private_ip" {
  value = azurerm_network_interface.worker3.private_ip_address
}

output "worker3_nic_id" {
  value = azurerm_network_interface.worker3.id
}

