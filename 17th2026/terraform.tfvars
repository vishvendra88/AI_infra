x = {
  rgs1 = {
    name   = "rgs-dev02-ad"
    loc    = "eastus"
    manage = "pravin"
  }
  rgs2 = {
    name   = "rgs-dev03-ad"
    loc    = "westus"
    manage = "sahil"
  }
}

y = {
  stg1012 = {
    name  = "previn198805"
    loc   = "eastus"
    group = "rgs1"
    tier  = "Standard"
    rep   = "LRS"
  }

  stg10123 = {
    name  = "sahil198805"
    loc   = "eastus"
    group = "rgs2"
    tier  = "Standard"
    rep   = "LRS"
  }
}