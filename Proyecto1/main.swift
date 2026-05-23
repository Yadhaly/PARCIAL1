
let parqueo = Parqueo(
    nombre: "Parqueo",
    tarifaHora: 20.0
)

print("PARQUEO: \(parqueo.nombre)")

for i in 1...5 {

    let espacio = Espacio(numero: i)
    parqueo.agregarEspacio(espacio: espacio)
}

let vehiculo1 = Vehiculo(
    placa: "HAA1234",
    marca: "Toyota",
    color: "Rojo",
    tipo: "Carro"
)

let vehiculo2 = Vehiculo(
    placa: "HBB5678",
    marca: "Honda",
    color: "Negro",
    tipo: "Moto"
)

let vehiculo3 = Vehiculo(
    placa: "HCC9999",
    marca: "Ford",
    color: "Blanco",
    tipo: "Camioneta"
)

parqueo.ingresarVehiculo(
    vehiculo: vehiculo1,
    horaEntrada: 8
)

print("")

parqueo.ingresarVehiculo(
    vehiculo: vehiculo2,
    horaEntrada: 9
)

print("")

parqueo.ingresarVehiculo(
    vehiculo: vehiculo1,
    horaEntrada: 10
)

print("")
parqueo.retirarVehiculo(
    placa: "HAA1234",
    horaSalida: 11
)

print("")

parqueo.mostrarVehiculosDentro()

print("")

let reporte = ReporteParqueo(parqueo: parqueo)

reporte.mostrarEspaciosDisponibles()

print("")

reporte.mostrarTotalRecaudado()