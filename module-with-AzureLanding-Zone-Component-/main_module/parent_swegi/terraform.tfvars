swegiy={
    rg-swegiy-dev={
        n="rg-swegiy-dev"
        l="eastus"
        m="Guptaji"
    }

     rg-swegiy-qa={
        n="rg-swegiy-qa"
        l="centralus"
        m="sharmaji"
    } 

     rg-swegiy-prod={
        n="rrg-swegiy-prod"
        l="westus"
        m="Goyalshab"
    }
} 

v={
    vnet-swegiy-dev={
        n="vnet-swegiy-dev1"
        l="eastus"
        g="rg-swegiy-dev" 
        ad=["192.168.0.0/24"]
    }

    vnet-swegiy-qa={
        n="vnet-swegiy-qa1"
        l="centralus"
        g="rg-swegiy-qa" 
        ad=["192.168.1.0/24"]
    }


    vnet-swegiy-prod={
        n="vnet-swegiy-prod"
        l="westus"
        g="rrg-swegiy-prod" 
        ad=["192.168.2.0/24"]
    }
}