rgs={
    rg1= {
    name="chandra-rg1-dev"
    location="East US"
    tags={
    environment="dev"
   
    }
    }
     rg2= {
    name="chandra-rg2-dev"
    location="East US"
    }

}

storage_accounts={
  sta1={
    name="chandrastorageacc1dev"
    resource_group_name="chandra-rg1-dev"
    location="East US"
    account_tier="Standard"
    account_replication_type="GRS"
    tags={
      environment="dev"
    }
  }

}

vnets = {

  vnet1 = {
    name = "chandra-vnet"
    location  = "East US"
    resource_group_name = "chandra-rg1-dev"
     address_space = ["10.0.0.0/16"]
     dns_servers =    ["10.0.0.4", "10.0.0.5"]   

subnets = {

  subnet1 = {

subnet_name = "chandra-subnet1"
address_prefixes = ["10.0.1.0/24"]

  }

subnet2 = {

subnet_name = "chandra-subnet2"
address_prefixes = ["10.0.2.0/24"]


}


  }
}
}