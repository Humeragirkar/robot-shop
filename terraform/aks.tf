resource "azurerm_kubernetes_cluster" "aks" {
  name                = "robotshop-aks"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "robotshop"

  default_node_pool {
    name       = "nodepool1"
    node_count = 2
    vm_size    = "standard_dc2s_v3"
  }

  identity {
    type = "SystemAssigned"
  }
}
