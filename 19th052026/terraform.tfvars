x = {
  rgs13 = {
    n = "rg-argus-dev110"
    l = "eastus"
    m = "archana"
  } 

  rgs14 = {
    n = "rg-argus-QA110"
    l = "eastus"
    m = "gaurav"
  }

  rgs15 = {
    n = "rg-argus-Prod110"
    l = "westus"
    m = "Mohit"
  }

 


}

y = {
  vnet-argus-dev110 = {
    n   = "vnet-argus"
    l   = "eastus"
    g   = "rgs13"
    add = ["10.0.0.0/16"]
    

  }
}

z = {
  subnet-argus-dev = {
    n = "subnet-argus-dev"

    g   = "rgs13"
    vnt = "vnet-argus-dev110"
    ap  = ["10.0.1.0/24"]
  }
  subnet-argus-QA = {
    n = "subnet-argus-QA"

    g   = "rgs13"
    vnt = "vnet-argus-dev110"
    ap  = ["10.0.2.0/24"]
  }
  subnet-argus-Prod = {
    n = "subnet-argus-prod"

    g   = "rgs13"
    vnt = "vnet-argus-dev110"
    ap  = ["10.0.3.0/24"]
  }

}

