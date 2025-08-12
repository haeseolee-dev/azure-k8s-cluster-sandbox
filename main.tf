module "resource_group" {
  source = "./modules/resource-group"

  ## Inject Variables
  common_tags = var.common_tags
}

module "network" {
  source = "./modules/virtual-network"

  ## Inject Variables
  resource_group_name     = module.resource_group.resource_group_name
  resource_group_location = module.resource_group.resource_group_location
  common_tags             = var.common_tags
}

module "server" {
  source = "./modules/virtual-machine"

  ## Inject Variables
  resource_group_name     = module.resource_group.resource_group_name
  resource_group_location = module.resource_group.resource_group_location
  public_subnet_id        = module.network.public_subnet_id
  private_subnet_id       = module.network.private_subnet_id
  common_tags             = var.common_tags
}

module "security_rule" {
  source = "./modules/security"

  ## Inject Variables
  resource_group_name     = module.resource_group.resource_group_name
  resource_group_location = module.resource_group.resource_group_location

  jumpbox_vm_name      = module.server.jumpbox_vm_name
  controlplane_vm_name = module.server.controlplane_vm_name
  worker1_vm_name      = module.server.worker1_vm_name
  worker2_vm_name      = module.server.worker2_vm_name
  worker3_vm_name      = module.server.worker3_vm_name

  jumpbox_nic_id      = module.server.jumpbox_nic_id
  controlplane_nic_id = module.server.controlplane_nic_id
  worker1_nic_id      = module.server.worker1_nic_id
  worker2_nic_id      = module.server.worker2_nic_id
  worker3_nic_id      = module.server.worker3_nic_id

  common_tags = var.common_tags
}
