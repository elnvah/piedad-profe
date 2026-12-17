# Ficha de Propuesta del Caso de Negocio - EFT DSY1102

- **Integrantes:** [Nombre Integrante 1] y [Nombre Integrante 2]
- **Nombre del negocio y descripcion:** Clinica Veterinaria VidaAnimal. Aplicacion de escritorio en JavaFX conectada a MySQL para gestionar pacientes animales que ingresan a atencion clinica, controlando su estado, tutor responsable y costo estimado sin planillas dispersas ni registros duplicados.
- **Elemento principal, datos comunes y tipos (C1):** `Paciente` (clase abstracta) con `codigoFicha`, `nombre`, `raza`, `edadMeses` (0 a 300), `pesoKg` (0.1 a 120) y `estado`.
  - **Perro:** `tamano` (`pequeno`, `mediano`, `grande`) y `nivelActividad` (`bajo`, `moderado`, `alto`).
  - **Gato:** `tipoPelaje` (`corto`, `semilargo`, `largo`) y `esIndoor` (`true`/`false`).
  - **Ave:** `envergaduraCm` (5 a 180) y `especieTipo` (`psitacido`, `canario`, `exotica`).
- **Valor calculado y regla de calculo de cada tipo (C2):** Costo estimado de atencion (`calcularCostoEstimado()`).
  - **Perro:** $22.000 base + $6.000 si `tamano` es `grande`.
  - **Gato:** $18.000 base + $4.000 si `tipoPelaje` es `largo`.
  - **Ave:** $25.000 base + $5.000 si `envergaduraCm > 40`.
- **Comportamiento comun (C3):** Interfaz `Programable` con `calcularDuracionEstimadaMinutos()` y `obtenerInstruccionPreparacion()`, implementada por los distintos tipos de `Paciente`.
- **Entidad relacionada (C4):** `Tutor` (`rut` PK, `nombreCompleto`, `telefono` de 9 digitos). Relacion 1 a muchos (un tutor puede tener varios pacientes asociados).
- **Identificador unico (C5):** `codigoFicha` con formato `PAC-0000` (ejemplos validos: `PAC-0104`, `PAC-2089`), unico y bloqueado en edicion.
- **Valores del estado, en orden (C6):** `Ingresado`, `En atencion`, `Listo para retiro`, `Retirado`.
- **Parametros variantes (R2 y R3):** Maximo 3 pacientes por tutor (R2) y capacidad maxima de 8 perros, 8 gatos y 5 aves no retiradas (R3).

## Modelo Entidad-Relacion (MER Normalizado 3FN)

```text
+----------------------+          +----------------------------------+
|        TUTOR         |          |             PACIENTE             |
+----------------------+          +----------------------------------+
| PK rut VARCHAR(12)   | 1      N | PK codigo_ficha VARCHAR(10)      |
|    nombre_completo   |----------| FK rut_tutor VARCHAR(12)         |
|    telefono CHAR(9)  |          |    nombre VARCHAR(60)            |
+----------------------+          |    raza VARCHAR(60)              |
                                  |    edad_meses INT                |
                                  |    peso_kg DECIMAL(5,2)          |
                                  |    estado VARCHAR(25)            |
                                  |    tipo_paciente VARCHAR(15)     |
                                  |    tamano VARCHAR(20) NULL       |
                                  |    nivel_actividad VARCHAR(20)   |
                                  |    tipo_pelaje VARCHAR(20) NULL  |
                                  |    es_indoor BOOLEAN NULL        |
                                  |    envergadura_cm INT NULL       |
                                  |    especie_tipo VARCHAR(20) NULL |
                                  +----------------------------------+
```
