##create a new file vm.tf copy from line 2 till 33
  resource "azurerm_linux_virtual_machine" "web_vm" {
  name                = "${local.resource_name_prefix}-webvm"
  location            = azurerm_resource_group.myrg.location #this vnet need a location
  resource_group_name = azurerm_resource_group.myrg.name   
  size                = "Standard_D2als_v6"
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.web_nic.id,
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh-keys/terraform-azure.pem.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "ubuntu-pro"
    version   = "latest"
  }
  custom_data = filebase64("${path.module}/app.sh")
}

output "web_vm_public_ip" {
  value = azurerm_public_ip.web_public_ip.ip_address
}

#exercise
  1. do terraform apply 
  2. once applied complete go into your resource group your will see your virtual machine
  3. copy the public paste it in the browser you will see the test page if not remove https and put http
  4. lets login insidew the vm
  a. cd ssh-keys
  b. change the public ip to your public which is visible in your terminal
  ssh -i .\terraform-azure.pem azureuser@20.124.176.21
  c. once login run a command curl localhost
  d. then exit the linux terminal exit
  e. cd ..
