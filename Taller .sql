
DROP DATABASE IF EXISTS UniversidadDB;

CREATE DATABASE UniversidadDB;

USE UniversidadDB;

-- 1. Tabla catálogo de Departamentos (Resultado de 3FN)
CREATE TABLE Departamentos (
    DepartamentoID INT AUTO_INCREMENT PRIMARY KEY,
    NombreDepartamento VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Tabla de Profesores (Resultado de 2FN y 3FN)
CREATE TABLE Profesores (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100) NOT NULL,
    DepartamentoID INT NOT NULL,
    CONSTRAINT fk_profesor_departamento
        FOREIGN KEY (DepartamentoID) REFERENCES Departamentos(DepartamentoID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 3. Tabla de Cursos (Resultado de 2FN y 3FN)
CREATE TABLE Cursos (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100) NOT NULL,
    DepartamentoID INT NULL,
    CONSTRAINT fk_curso_departamento
        FOREIGN KEY (DepartamentoID) REFERENCES Departamentos(DepartamentoID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- 4. Tabla de Estudiantes (Resultado de 2FN)
CREATE TABLE Estudiantes (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100) NOT NULL
);

-- 5. Tabla asociativa Estudiantes - Cursos (Resultado de 4FN: elimina dependencia multivaluada)
CREATE TABLE Inscripciones (
    EstudianteID INT NOT NULL,
    CursoID INT NOT NULL,
    PRIMARY KEY (EstudianteID, CursoID),
    CONSTRAINT fk_inscripcion_estudiante
        FOREIGN KEY (EstudianteID) REFERENCES Estudiantes(EstudianteID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_inscripcion_curso
        FOREIGN KEY (CursoID) REFERENCES Cursos(CursoID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- 6. Tabla asociativa Cursos - Profesores (Resultado de 4FN: elimina dependencia multivaluada)
CREATE TABLE AsignacionesDocentes (
    CursoID INT NOT NULL,
    ProfesorID INT NOT NULL,
    PRIMARY KEY (CursoID, ProfesorID),
    CONSTRAINT fk_asignacion_curso
        FOREIGN KEY (CursoID) REFERENCES Cursos(CursoID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_asignacion_profesor
        FOREIGN KEY (ProfesorID) REFERENCES Profesores(ProfesorID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);