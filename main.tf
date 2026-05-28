resource "azurerm_resource_group_name" "rgs1"{
    for_each=var.resources
        name=each.value.name
        location=each.value.location
    }


resource "azurerm_virtual_network" "virtualnetowrk1"{
    for_each=var.Vnet
        name=each.value.name
        resource_group_name=azurerm_resource_group.rgs1[each.value.rg_key].name
        location=azurerm_resource_group.rgs1[each.value.rg_key].location
        address_space=each.value.address_space
    }

    resource "azurerm_subnet" "subnet1"{
        for_each=var.Subnet
        name=each.value.name
        resource_group_name=each.value.resource_group_name
        virtual_network_name=each.value.virtual_network_name
        address_prefixes=each.value.addrss_prefixes
    }

