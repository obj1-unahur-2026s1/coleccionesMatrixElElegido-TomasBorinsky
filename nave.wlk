import personajes.*

object nave{
    const property pasajeros = [neo, morfeo, trinity]

    method elDeMayorVitalidad(){
        return pasajeros.max({c => c.vitalidad()})
    }

    method elDeMenorVitalidad(){
        return pasajeros.min({c => c.vitalidad()})
    }

    method cantidadDePasajeros(){
      return pasajeros.size()
    }

    method sacarDeLaNave(unPasajero){
        if (pasajeros.contains(unPasajero)){
            pasajeros.remove(unPasajero)
        }
        else{
            self.error("el pasajero no esta en la nave")
        }
    }

    method agregarALaNave(unPasajero){
        if (not pasajeros.contains(unPasajero)){
            pasajeros.add(unPasajero)
        }
        else{
            self.error("el pasajero ya esta en la nave")
        }
        
    }

    method estaEquilibrada(){
        return self.elDeMayorVitalidad().vitalidad() <= self.elDeMenorVitalidad().vitalidad()*2
    }

    method elElegidoEstaEnLaNave(){
        return pasajeros.any({ c => c.esElElegido()})
    }

    method chocar(){
        pasajeros.forEach({c => c.saltar()})
        pasajeros.clear()
    }

    method acelerar(){
        const listaDeNoElegidos=pasajeros.filter({c => not c.esElElegido()})
        listaDeNoElegidos.forEach({c => c.saltar()})
    }
}



