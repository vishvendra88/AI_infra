module "rg_module" {
    source = "../child-module/resource-group"
    x=var.a
  
}

module "vnet_module" {
  source = "../child-module/virtual-network"
  y=var.b

}


module "subnet_module" {
    source = "../child-module/subnet"
    s=var.sub
  
} 

module "public_module" {
    source = "../child-module/public-ip"
    p=var.pub
  
}