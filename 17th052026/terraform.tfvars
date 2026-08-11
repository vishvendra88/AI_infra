x={
    rgs1={
     name="rg-app21-dev"
    loc  ="eastus"
    manage="gaurav"

    }

    rgs2={
        name="rg-app22-qa"
        loc ="westus"
        manage ="Abhay"
    }
} 

y = {
  stg1 = {
    name  = "gaurave78901"
    loc   = "eastus"
    group = "rg-app21-dev"
    tier  = "Standard"
    rep   = "LRS"
  }

  stg2 = {
    name  = "abhay7901"
    loc   = "westus"
    group = "rg-app22-qa"
    tier  = "Standard"
    rep   = "LRS"
  }
}