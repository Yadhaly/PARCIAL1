class Space {

    var numero: Int
    var ocupado: Bool
    var vehiculo: Vehiculo?

    init(numero: Int) {

        self.numero = numero
        self.ocupado = false
        self.vehiculo = nil
    }

    func ocupar(vehiculo: Vehiculo) {

        self.vehiculo = vehiculo
        self.ocupado = true
    }
    func liberar() {
        self.vehiculo = nil
        self.ocupado = false
    }
    func mostrarEspacio() {
        print("Número de espacio: \(numero)")
        print("Ocupado: \(ocupado)")
        if let vehiculo = vehiculo {
            print("Vehículo en el espacio:")
            vehiculo.mostrarVehiculo()
        } else {
            print("No hay vehículo en este espacio.")
        }
    }

}