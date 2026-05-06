object neo{
    var energia=100
    method saltar(){
        energia/=2
    }

    method vitalidad(){
        return energia/10
    }

    method esElElegido(){
        return true
    }

}

object morfeo{
    var property vitalidad = 8
    var estaCansado=false


    method saltar(){
        estaCansado = !estaCansado
        vitalidad-=1    
    }

    method esElElegido(){
        return false
    }
}

object trinity{
    const property vitalidad = 0 
    
    method esElElegido(){
        return false
    }

    method saltar(){
    }
}