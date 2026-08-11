rgsp = {
  rg104 = {
    nam   = "rg-dev-hax109"
    loc   = "eastus"
    mange = "gaurav"
  }
}


stgsp = {
  stg104 = {
    nam   = "stghax104"
    loc   = "eastus"
    group = "rg-dev-hax109"
    tie   = "Standard"
    rep   = "LRS"
  }
}


vnetp = {
  vnetp104 = {
    nam   = "vnet104"
    loc   = "eastus"
    group = "rg-dev-hax109"
    add   = ["10.0.0.0/16"]

  }
}