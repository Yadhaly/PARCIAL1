#!/usr/bin/env kotlin

@file:Suppress("MISSING_DEPENDENCY_SUPERCLASS_IN_TYPE_ARGUMENT")


fun main() {
    var v1: Double = 1.0
    println(v1)
    var msg: String = "Hello"
    println(msg)

    val constante = 3.14
    println(constante)

    val v2: Int = 10
    val v3 = "11"

    var resultado=v2+v3.toInt()
    println(resultado)

    //opcionales
    var apellido: String? = null
    apellido = "Ramirez"

    apellido?.let{
        println("Apellido: $it")
    }?:println("Apellido is null")

    //when o switch
    val dia=3

    when (dia) {
        1->println("Lunes")
        2->println("Martes")
        3->println("Miercoles")
        else -> "La semana tiene 7 dias!"
    }

    //arreglos
    var array=arrayOf("Luis","Mario",2,5,1, true )
        array+="Lucas"
        println(array)
        println(array.contentToString())
        println(array.joinToString())

    var array2=arrayOf(1,2,3)

    //ciclo for
    for(item in array2){
        println(item)
    }

}