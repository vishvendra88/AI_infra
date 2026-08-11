x={
    "rg-vnet-dev401"="eastus"
}

z = {
  vnetdev401 = {
    name    = "vnetde401-app01"
    loc     = "westus"
    group   = "rg-vnet-dev401"

    address = ["10.0.0.0/16"]

    dns = [
      "10.0.0.4",
      "10.0.0.5"
    ]
  }
}