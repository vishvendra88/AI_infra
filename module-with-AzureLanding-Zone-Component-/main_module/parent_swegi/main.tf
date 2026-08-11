module "rg-swegi-module" {
    source ="../child_module/rgs_module"
    rgs=var.swegiy
  
}

module "vnet-swegi-module" {
    source = "../child_module/vnet"
    z= var.v
  
}