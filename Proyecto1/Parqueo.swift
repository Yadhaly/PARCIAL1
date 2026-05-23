class Parqueo {

    var nombre: String
    var espacios: [Espacio]
    var tickets: [TicketParqueo]
    var tarifaHora: Double

    init(nombre: String, tarifaHora: Double) {

        self.nombre = nombre
        self.tarifaHora = tarifaHora
        self.espacios = []
        self.tickets = []
    }

    func agregarEspacio(espacio: Espacio) {

        espacios.append(espacio)
    }

    func mostrarEspacios() {

        for espacio in espacios {
            espacio.mostrarEspacio()
        }
    }

    func buscarEspacioDisponible() -> Espacio? {

        for espacio in espacios {

            if !espacio.ocupado {
                return espacio
            }
        }

        return nil
    }

    func ingresarVehiculo(vehiculo: Vehiculo, horaEntrada: Int) {

        if vehiculo.placa.isEmpty {

            print("ERROR: La placa no puede estar vacia.")
            return
        }

        for ticket in tickets {

            if ticket.vehiculo.placa == vehiculo.placa && ticket.activo {

                print("ERROR:")
                print("El vehiculo con placa \(vehiculo.placa) ya se encuentra dentro del parqueo.")
                return
            }
        }

        guard let espacioDisponible = buscarEspacioDisponible() else {

            print("No hay espacios disponibles.")
            return
        }

        espacioDisponible.ocupar(vehiculo: vehiculo)

        let ticket = TicketParqueo(
            numeroTicket: tickets.count + 1,
            vehiculo: vehiculo,
            espacio: espacioDisponible,
            horaEntrada: horaEntrada
        )

        tickets.append(ticket)

        print("Vehiculo ingresado correctamente.")
        vehiculo.mostrarVehiculo()
        print("Espacio asignado: \(espacioDisponible.numero)")
        print("Hora de entrada: \(horaEntrada):00")
    }

    func retirarVehiculo(placa: String, horaSalida: Int) {

        for ticket in tickets {

            if ticket.vehiculo.placa == placa && ticket.activo {

                ticket.registrarSalida(
                    horaSalida: horaSalida,
                    tarifaHora: tarifaHora
                )

                ticket.espacio.liberar()

                let horas = max(1, horaSalida - ticket.horaEntrada)

                print("SALIDA REGISTRADA")
                print("Placa: \(placa)")
                print("Espacio: \(ticket.espacio.numero)")
                print("Hora entrada: \(ticket.horaEntrada):00")
                print("Hora salida: \(horaSalida):00")
                print("Horas: \(horas)")
                print("Total a pagar: L \(ticket.totalPagar)")

                return
            }
        }

        print("ERROR: El vehiculo no se encuentra dentro del parqueo.")
    }

    func mostrarVehiculosDentro() {

        print("VEHICULOS DENTRO:")

        for ticket in tickets {

            if ticket.activo {

                print("Placa: \(ticket.vehiculo.placa)")
                print("Marca: \(ticket.vehiculo.marca)")
                print("Espacio: \(ticket.espacio.numero)")
            }
        }
    }

    func mostrarHistorialTickets() {

        for ticket in tickets {
            ticket.mostrarTicket()
        }
    }
}