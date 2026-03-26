mutable struct Persona
    nombre::String
    salario::Float64
    profesion::String
end

mutable struct ControladorPersonas
    personas::Vector{Persona}
end

function ControladorPersonas()
    return ControladorPersonas(Persona[])
end

function agregar_persona!(controlador::ControladorPersonas, persona::Persona)
    push!(controlador.personas, persona)
end

function ordenar_por_profesion(controlador::ControladorPersonas)
    return sort(controlador.personas, by = p -> p.profesion)
end

function imprimir_personas(personas::Vector{Persona})
    for p in personas
        println("Nombre: $(p.nombre), Salario: $(p.salario), Profesión: $(p.profesion)")
    end
end

function main()
    controlador = ControladorPersonas()

    agregar_persona!(controlador, Persona("Ana", 3000.0, "Ingeniera"))
    agregar_persona!(controlador, Persona("Luis", 2500.0, "Doctor"))
    agregar_persona!(controlador, Persona("Carlos", 2800.0, "Abogado"))
    agregar_persona!(controlador, Persona("Marta", 3200.0, "Ingeniera"))
    agregar_persona!(controlador, Persona("Pedro", 2200.0, "Profesor"))
    agregar_persona!(controlador, Persona("Sofia", 3100.0, "Doctora"))
    agregar_persona!(controlador, Persona("Jorge", 2700.0, "Arquitecto"))
    agregar_persona!(controlador, Persona("Lucia", 2900.0, "Ingeniera"))
    agregar_persona!(controlador, Persona("Miguel", 2600.0, "Profesor"))
    agregar_persona!(controlador, Persona("Elena", 3300.0, "Abogada"))
    agregar_persona!(controlador, Persona("Raul", 2400.0, "Doctor"))
    agregar_persona!(controlador, Persona("Carmen", 3500.0, "Arquitecta"))
    agregar_persona!(controlador, Persona("Diego", 2100.0, "Profesor"))
    agregar_persona!(controlador, Persona("Paula", 3000.0, "Ingeniera"))
    agregar_persona!(controlador, Persona("Andres", 2800.0, "Abogado"))
    agregar_persona!(controlador, Persona("Valeria", 3400.0, "Doctora"))
    agregar_persona!(controlador, Persona("Fernando", 2600.0, "Arquitecto"))
    agregar_persona!(controlador, Persona("Natalia", 3100.0, "Ingeniera"))
    agregar_persona!(controlador, Persona("Hugo", 2300.0, "Profesor"))
    agregar_persona!(controlador, Persona("Laura", 3200.0, "Abogada"))

    println("Lista de personas")
    imprimir_personas(controlador.personas)

    println("\nLista ordenada por profesión")
    personas_ordenadas = ordenar_por_profesion(controlador)
    imprimir_personas(personas_ordenadas)
end

main()