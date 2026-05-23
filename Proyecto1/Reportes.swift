class Reportes {

    var parqueo: Parqueo

    init(parqueo: Parqueo) {

        self.parqueo = parqueo
    }

    func mostrarEspaciosDisponibles() {

        print("ESPACIOS DISPONIBLES:")

        for espacio in parqueo.espacios {

            if !espacio.ocupado {
                print("Espacio \(espacio.numero) - Disponible")
            }
        }
    }

    func mostrarEspaciosOcupados() {

        print("ESPACIOS OCUPADOS:")

        for espacio in parqueo.espacios {

            if espacio.ocupado {
                print("Espacio \(espacio.numero) - Ocupado")
            }
        }
    }

    func mostrarTotalRecaudado() {

        var total = 0.0

        for ticket in parqueo.tickets {
            total += ticket.totalPagar
        }

        print("TOTAL RECAUDADO:")
        print("L \(total)")
    }
}