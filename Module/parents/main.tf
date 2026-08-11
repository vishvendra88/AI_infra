module "rgsp-module" {
  source = "../child/rgs"
  rg     = var.rgsp

}

module "stgp-module" {
  source     = "../child/stgs"
  stgs       = var.stgsp
  depends_on = [module.rgsp-module]

}

module "VNETP-module" {
  source     = "../child/vnet"
  vnet       = var.vnetp
  depends_on = [module.rgsp-module]

}