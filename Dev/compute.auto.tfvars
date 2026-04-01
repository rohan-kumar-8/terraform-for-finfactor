virtual_machines = {
  "vm1" = {
    name                            = "vm-ci-sit-jumpbox-01"
    resource_group_name             = "rg-ci-test-01"
    location                        = "centralindia"
    size                            = "Standard_B2s"
    os_type                         = "Linux"
    disable_password_authentication = false
    admin_username                  = "adminuser"
    admin_password                  = "P@ssw0rd1234!"
    vnet_name                       = "vnet-ci-test-01"
    subnet_name                     = "snet-ci-dev-aks-01"
    nic_name                        = "nic-vm-ci-sit-jumpbox-01"
    private_ip_address_allocation   = "Dynamic"
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }
    enable_public_ip = true
    public_ip_name   = "sit-jumpbox-ip"
    tags = {
      product = "Common"
    }
    network_security_group = {
      name                = "nsg-vm-ci-sit-jumpbox-01"
      location            = "centralindia"
      resource_group_name = "rg-ci-test-01"
      security_rules = [
        {
          name                                       = "SSH"
          priority                                   = 300
          direction                                  = "Inbound"
          access                                     = "Allow"
          protocol                                   = "Tcp"
          source_port_range                          = "*"
          destination_port_range                     = "22"
          source_address_prefix                      = "*"
          destination_address_prefix                 = "*"
          description                                = ""
          source_port_ranges                         = []
          destination_port_ranges                    = []
          source_address_prefixes                    = []
          destination_address_prefixes               = []
          source_application_security_group_ids      = []
          destination_application_security_group_ids = []
        },
        {
          name                                       = "ssh-res"
          priority                                   = 299
          direction                                  = "Inbound"
          access                                     = "Allow"
          protocol                                   = "Tcp"
          source_port_range                          = "*"
          destination_port_range                     = "22"
          source_address_prefix                      = "172.16.0.0/24"
          destination_address_prefix                 = "*"
          description                                = ""
          source_port_ranges                         = []
          destination_port_ranges                    = []
          source_address_prefixes                    = []
          destination_address_prefixes               = []
          source_application_security_group_ids      = []
          destination_application_security_group_ids = []
        }
      ]
      tags = {
        product = "Common"
      }
    }
  }
}
