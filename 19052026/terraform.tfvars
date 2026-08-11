x={
    rgs10={
        name="vnet103"
        loc ="westus"
        manage="satish"
    }
    rgs11={
        name="vnet104"
        loc ="eastus"
        manage ="pravin"

    }
}

y={
    vnet103={
        vname ="vnet-dev001"
        loc ="westus"
        group ="rgs10"
        add  =["10.0.0.0/16"]
        
    }

    vnet104={
        vname ="vnet-dev001"
        loc ="westus"
        group ="rgs11"
        add  =["10.0.0.0/16"]
        
} 
}