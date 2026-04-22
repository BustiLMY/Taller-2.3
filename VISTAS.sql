-- Ejercicio 1:Crear una vista para mostrar todos los datos de los médicos y sus
-- especialidades.
DROP VIEW v_medicoEspecialidad;

CREATE VIEW v_medicoEspecialidad
(codM, nombresM, paternoM, maternoM, nombreEsp)
AS
SELECT tMedico.codM, tMedico.nombresM, tMedico.paternoM, tMedico.maternoM,
       tEspecialidad.nombreEsp
FROM tMedico
JOIN tEspecialidadDelMedico
  ON tMedico.codM = tEspecialidadDelMedico.codM
JOIN tEspecialidad
  ON tEspecialidadDelMedico.codEsp = tEspecialidad.codEsp;
  
SELECT * FROM v_medicoEspecialidad;

-- Ejercicio 2:A partir de la vista anterior, mostrar cuántas especialidades tiene
-- cada médico.

SELECT COUNT(*) AS cantidad_especialidades,
       codM, nombresM, paternoM, maternoM
FROM v_medicoEspecialidad
GROUP BY codM, nombresM, paternoM, maternoM;

-- ejercicio 3:A partir de la vista anterior, mostrar solamente a los médicos que
-- tengan 2 a más especialidades.
SELECT COUNT(*) AS cantidad_especialidades,
       codM,
       nombresM,
       paternoM,
       maternoM
FROM v_medicoEspecialidad
GROUP BY codM, nombresM, paternoM, maternoM
HAVING COUNT(*) >= 2;

-- ejercicio 4: Crear una vista que muestre solamente a las enfermedades que
-- aún no se hayan detectado en los diagnósticos de la Clínica.
DROP VIEW v_enfermedadesNoDetectadas;

CREATE VIEW v_enfermedadesNoDetectadas
(codE, nombreE)
AS
SELECT tEnfermedad.codE, tEnfermedad.nombreE
FROM tEnfermedad
LEFT JOIN tEnfermedadEnElDiagnostico
  ON tEnfermedad.codE = tEnfermedadEnElDiagnostico.codE
WHERE tEnfermedadEnElDiagnostico.codE IS NULL;

SELECT * FROM v_enfermedadesNoDetectadas;

-- ejercicio 5: Crear una vista que muestre a todas las especialidades para las
-- cuales aún no se tengan médicos en la Clínica.
DROP VIEW v_especialidadesSinMedico;

CREATE VIEW v_especialidadesSinMedico AS
SELECT e.codEsp, e.nombreEsp
FROM tEspecialidad e
LEFT JOIN tEspecialidadDelMedico em
  ON e.codEsp = em.codEsp
WHERE em.codEsp IS NULL;

SELECT * FROM v_especialidadesSinMedico;

-- Ejercicio 6: A partir de la vista anterior, mostrar cuántas especialidades aún no
-- tienen médico en la Clínica.
SELECT COUNT(*) AS cantidad_especialidades_sin_medico
FROM v_especialidadesSinMedico;

-- Ejercicio 7: Crear una vista que muestre los nombres de los pacientes cuyos
-- diagnósticos no estén relacionados con ninguna enfermedad.
DROP VIEW v_pacientesSinEnfermedad;

CREATE VIEW v_pacientesSinEnfermedad
(nombresP, paternoP, maternoP)
AS
SELECT tPaciente.nombresP, tPaciente.paternoP, tPaciente.maternoP
FROM tPaciente
JOIN tDiagnostico
  ON tPaciente.codP = tDiagnostico.codP
LEFT JOIN tEnfermedadEnElDiagnostico
  ON tDiagnostico.codD = tEnfermedadEnElDiagnostico.codD
WHERE tEnfermedadEnElDiagnostico.codD IS NULL;

SELECT * FROM v_pacientesSinEnfermedad;