-- Taller 2, apartado 1. Las tablas del centro deportivo.
--
-- Escribe aquí los CREATE TABLE de las cinco tablas: socios, salas, entrenadores, sesiones e
-- inscripciones, con los nombres de columna del enunciado. Se ejecuta sobre una base de datos
-- vacía, así que el orden importa: una tabla solo puede tener una clave ajena hacia otra que
-- ya existe. Al final, responde a la pregunta del apartado en el bloque RESPUESTA.

-- TODO 1

CREATE TABLE socios (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  alta DATE NOT NULL
);

CREATE TABLE salas (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL UNIQUE,
  afoto INTEGER NOT NULL CHECK (aforo > 0)
);

CREATE TABLE entrenadores (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  especialidad VARCHAR(100)
);

CREATE TABLE sesiones (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  actividad VARCHAR(100) NOT NULL,
  dia DATE NOT NULL,
  hora TIME NOT NULL,
  sala_id INTEGER NOT NULL REFERENCES salas(id),
  entrenador_id INTEGER NOT NULL REFERENCES entrenadores(id)
  UNIQUE (sala_id, dia, hora),
  UNIQUE (entrenador_id, dia, hora)
);

CREATE TABLE inscripciones (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  socio_id INTEGER NOT NULL REFERENCES socios(id),
  sesion_id INTEGER NOT NULL REFERENCES sesiones(id),
  asistio BOOLEAN NOT NULL,
  UNIQUE (socio_id, sesion_id)
);
-- ------------------------------------------------------------------------------------------
-- RESPUESTA: ¿se puede garantizar el aforo con un CHECK?
--
-- TODO 1: escribe aquí tu respuesta, en comentarios.
-- 
-- No se puede garantizar con un "CHECK" porque con una restricción "CHECK" 
-- solo puede evaluar valores de la fila actual, no puede hacer subconsultas 
-- sobre inscripciones ni leer el aforo de salas.
-- ------------------------------------------------------------------------------------------
