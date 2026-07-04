provider "azurerm" {
  features {}
}

# Create a resource group
resource "azurerm_linux_virtual_machine" "main" {
    name                  = "test-vm"
    resource_group_name   = "Devops"
    location              = "UK West "
    size                  = "Standard D2ps v6"
    admin_username        = "azureuser"
    network_interface_ids = [azurerm_network_interface.main.id]
    
    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }
    
    source_image_reference {
        publisher = "RedHat"
        offer     = "RHEL"
        sku       = "10.1"
        version   = "latest"
    }
    
   admin_username = "devops"
   admin_password = "Hithosh@250291"
   disable_password_authentication = false

  secure_boot_enabled = true
  vtpm_enabled        = true
}

# Create a network interface
resource"azurerm_network_interface" "main" {
    name                = "test-nic"
    location            = "UK West"
    resource_group_name = "Devops"
    
    
    ip_configuration {
        name                          = "test-ip-config"
        subnet_id                     = azurerm_subnet.main.id
        private_ip_address_allocation = "Dynamic"
    }
}
