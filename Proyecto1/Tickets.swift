class tickets {

    var numeroTicket: Int
    var vehiculo: Vehiculo
    var espacio: Espacio
    var horaEntrada: Int
    var horaSalida: Int?
    var totalPagar: Double
    var activo: Bool

    init(numeroTicket: Int,
         vehiculo: Vehiculo,
         espacio: Espacio,
         horaEntrada: Int) {

        self.numeroTicket = numeroTicket
        self.vehiculo = vehiculo
        self.espacio = espacio
        self.horaEntrada = horaEntrada
        self.horaSalida = nil
        self.totalPagar = 0.0
        self.activo = true
    }

    func calcularPago(tarifaHora: Double) -> Double {

        guard let salida = horaSalida else {
            return 0
        }

        var horas = salida - horaEntrada

        // Si estuvo 0 horas, cobrar 1 hora
        if horas <= 0 {
            horas = 1
        }

        return Double(horas) * tarifaHora
    }

    func registrarSalida(horaSalida: Int, tarifaHora: Double) {

        if horaSalida < horaEntrada {

            print("ERROR: La hora de salida no puede ser menor que la hora de entrada.")
            return
        }

        self.horaSalida = horaSalida
        self.totalPagar = calcularPago(tarifaHora: tarifaHora)
        self.activo = false
    }

    func mostrarTicket() {

        print("Ticket #\(numeroTicket)")
        print("Placa: \(vehiculo.placa)")
        print("Espacio: \(espacio.numero)")
        print("Hora entrada: \(horaEntrada):00")

        if let salida = horaSalida {
            print("Hora salida: \(salida):00")
        }

        print("Total a pagar: L \(totalPagar)")
    }
}