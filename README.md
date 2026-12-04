# Normalización de Base de Datos: Universidad

Este repositorio contiene el diseño relacional normalizado hasta la **Cuarta Forma Normal (4FN)** partiendo de la tabla monolítica `Universidad`, eliminando anomalías de inserción, actualización y borrado.

## Tabla Original (Sin Normalizar)
`Universidad(EstudianteID, NombreEstudiante, CursoID, NombreCurso, ProfesorID, NombreProfesor, Departamento)`

---

## Proceso de Normalización Aplicado

### 1. Primera Forma Normal (1FN)
* **Objetivo:** Garantizar atomicidad en los atributos y definir una clave primaria única.
* **Acciones tomadas:**
  * Se verificó que cada celda contenga un único valor atómico (sin listas ni grupos repetitivos en una misma columna).
  * Se identificó la clave primaria compuesta inicial `(EstudianteID, CursoID, ProfesorID)` para identificar de forma única cada registro de inscripción e impartición.

### 2. Segunda Forma Normal (2FN)
* **Objetivo:** Eliminar las dependencias parciales respecto a la clave primaria compuesta.
* **Acciones tomadas:**
  * `NombreEstudiante` dependía únicamente de `EstudianteID` -> Se extrajo a la tabla **`Estudiantes`**.
  * `NombreCurso` dependía únicamente de `CursoID` -> Se extrajo a la tabla **`Cursos`**.
  * `NombreProfesor` y `Departamento` dependían únicamente de `ProfesorID` -> Se extrajeron a la tabla **`Profesores`**.

### 3. Tercera Forma Normal (3FN)
* **Objetivo:** Eliminar las dependencias transitivas (atributos no clave que dependen de otros atributos no clave).
* **Acciones tomadas:**
  * En la tabla `Profesores`, el atributo `Departamento` dependía del profesor, pero un departamento es una entidad independiente cuyo nombre se repetía por cada docente -> Se extrajo `Departamento` a su propia tabla catálogo **`Departamentos`** (`DepartamentoID`, `NombreDepartamento`), relacionándola mediante una clave foránea (`DepartamentoID`) en `Profesores` (y opcionalmente en `Cursos` si los cursos pertenecen a un departamento).

### 4. Cuarta Forma Normal (4FN)
* **Objetivo:** Eliminar las dependencias multivaluadas independientes (evitar el producto cartesiano de hechos independientes dentro de una misma tabla).
* **Acciones tomadas:**
  * En la tabla de relación `(EstudianteID, CursoID, ProfesorID)` coexistían dos hechos independientes: qué cursos toma un estudiante y qué profesores imparten cada curso. Si un curso tiene 2 profesores y 30 estudiantes, se requerían 60 filas redundantes.
  * Se descompuso la relación ternaria en dos tablas asociativas binarias independientes:
    1. **`Inscripciones`** (`EstudianteID`, `CursoID`): registra qué estudiantes cursan qué materias.
    2. **`AsignacionesDocentes`** (`CursoID`, `ProfesorID`): registra qué profesores imparten qué materias.
   

    link diagrama: https://drawsql.app/draw?t=4f335ed3-4945-437e-8a79-ff49c54bd8bc&view=1
