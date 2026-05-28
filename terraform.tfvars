resources={
    rg1={
        name="HCL_dev"
        location="eastus"
    }
rg2={
    name="HCL_test"
    location="westus"
}
}

Vnet={
    vnet1={
        name="dev_vnet"
        rg_key="rg1"
        address_space=["10.0.0.0/24"]
    }
    vnet2={
        name="test_vnet"
        rg_key="rg2"
        address_space=["10.0.0.0/30"]
    }
}

Subnet={
    subnet1={
        name="dev_subnet"
        virtual_network_name="vnet1"
        address_prefixes=["10.0.0.0/26"]
    }
    subnet2={
        name="test_subnet"
        virtual_network_name="vnet2"
        address_prefixes=["10.0.0.0/26"]
    }
}


