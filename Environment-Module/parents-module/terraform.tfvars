a={
    rgs={
        n="rg-dev-nginx"
        l="eastus"
        m="vish"
    }
} 

b={
    vnet-nginx={
        n="vnet-nginx-dev"
        l="eastus"
        g="rg-dev-nginx"
        address=["192.168.0.0/16"]
    }
} 

sub = {
    sub-net={
        n="subnet254"
        g="eastus"
        vnet="vnet-nginx-dev"
        add=["192.168.1.0/24"]
    }
}


pub={
    publicip={
        n="public-ip1"
        l="eastus"
        g="rg-dev-nginx"
        method="Static"
    }
}