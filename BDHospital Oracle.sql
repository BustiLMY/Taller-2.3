-- =========================================
-- 1. ELIMINAR TABLAS 
-- =========================================
DROP TABLE tEnfermedadEnElDiagnostico CASCADE CONSTRAINTS;
DROP TABLE tEspecialidadDelMedico CASCADE CONSTRAINTS;
DROP TABLE tDiagnostico CASCADE CONSTRAINTS;
DROP TABLE tEnfermedad CASCADE CONSTRAINTS;
DROP TABLE tEspecialidad CASCADE CONSTRAINTS;
DROP TABLE tMedico CASCADE CONSTRAINTS;
DROP TABLE tPaciente CASCADE CONSTRAINTS;

-- =========================================
-- 2. CREAR TABLAS
-- =========================================
CREATE TABLE tPaciente
(
codP VARCHAR2(4) PRIMARY KEY,
tipoDocP VARCHAR2(15),
nroDocP VARCHAR2(12),
paternoP VARCHAR2(50),
maternoP VARCHAR2(50),
nombresP VARCHAR2(50),
fechaNacimientoP DATE,
generoP CHAR(1)
);

CREATE TABLE tMedico
(
codM VARCHAR2(4) PRIMARY KEY,
tipoDocM VARCHAR2(15),
nroDocM VARCHAR2(12),
paternoM VARCHAR2(50),
maternoM VARCHAR2(50),
nombresM VARCHAR2(50),
celularM VARCHAR2(12),
fechaNacimientoM DATE,
generoM CHAR(1)
);

CREATE TABLE tEspecialidad
(
codEsp VARCHAR2(4) PRIMARY KEY,
nombreEsp VARCHAR2(70),
descripcionEsp VARCHAR2(100)
);

CREATE TABLE tEnfermedad
(
codE VARCHAR2(4) PRIMARY KEY,
nombreE VARCHAR2(50),
descricionE VARCHAR2(100)
);

CREATE TABLE tDiagnostico
(
codD VARCHAR2(4) PRIMARY KEY,
fechaHoraD TIMESTAMP,
descripcionD VARCHAR2(100),
codP VARCHAR2(4),
codM VARCHAR2(4),
FOREIGN KEY (codP) REFERENCES tPaciente (codP),
FOREIGN KEY (codM) REFERENCES tMedico (codM)
);

CREATE TABLE tEspecialidadDelMedico
(
codEspM VARCHAR2(4) PRIMARY KEY,
codEsp VARCHAR2(4),
codM VARCHAR2(4),
fechaDeObtencionDeLaEspecialidadEspM DATE,
FOREIGN KEY (codEsp) REFERENCES tEspecialidad (codEsp),
FOREIGN KEY (codM) REFERENCES tMedico (codM)
);

CREATE TABLE tEnfermedadEnElDiagnostico
(
codED VARCHAR2(4) PRIMARY KEY,
codE VARCHAR2(4),
codD VARCHAR2(4),
FOREIGN KEY (codE) REFERENCES tEnfermedad (codE),
FOREIGN KEY (codD) REFERENCES tDiagnostico (codD)
);

-- 3. INSERTAR DATOS
-- PACIENTES 
INSERT INTO tPaciente VALUES('P01','DNI','70000001','Gomez','Perez','Juan',TO_DATE('01-01-2000','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P02','DNI','70000002','Torres','Ramos','Maria',TO_DATE('02-02-2001','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P03','DNI','70000003','Lopez','Diaz','Carlos',TO_DATE('03-03-1999','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P04','DNI','70000004','Fernandez','Ruiz','Ana',TO_DATE('04-04-2002','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P05','DNI','70000005','Sanchez','Vega','Luis',TO_DATE('05-05-1998','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P06','DNI','70000006','Ramirez','Flores','Lucia',TO_DATE('06-06-2000','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P07','DNI','70000007','Castro','Mendoza','Pedro',TO_DATE('07-07-1997','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P08','DNI','70000008','Rojas','Silva','Elena',TO_DATE('08-08-2003','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P09','DNI','70000009','Morales','Paredes','Jorge',TO_DATE('09-09-1996','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P10','DNI','70000010','Navarro','Ortega','Carmen',TO_DATE('10-10-2001','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P11','DNI','70000011','Gutierrez','Campos','Diego',TO_DATE('11-11-1995','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P12','DNI','70000012','Vargas','Reyes','Sofia',TO_DATE('12-12-2002','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P13','DNI','70000013','Herrera','Salas','Andres',TO_DATE('13-01-1994','DD-MM-YYYY'),'M');
INSERT INTO tPaciente VALUES('P14','DNI','70000014','Cruz','Delgado','Valeria',TO_DATE('14-02-2003','DD-MM-YYYY'),'F');
INSERT INTO tPaciente VALUES('P15','DNI','70000015','Mendoza','Acosta','Ricardo',TO_DATE('15-03-1998','DD-MM-YYYY'),'M');
COMMIT;
-- MEDICOS 
INSERT INTO tMedico VALUES('M1','DNI','80000001','Garcia','Lopez','Javier','999111111',TO_DATE('01-01-1970','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M2','DNI','80000002','Perez','Castro','Alejandra','999222222',TO_DATE('02-02-1975','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M3','DNI','80000003','Ramos','Torres','Miguel','999333333',TO_DATE('03-03-1980','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M4','DNI','80000004','Vega','Sanchez','Lucia','999444444',TO_DATE('04-04-1985','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M5','DNI','80000005','Diaz','Morales','Carlos','999555555',TO_DATE('05-05-1978','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M6','DNI','80000006','Flores','Navarro','Andrea','999666666',TO_DATE('06-06-1982','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M7','DNI','80000007','Silva','Gutierrez','Jose','999777777',TO_DATE('07-07-1979','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M8','DNI','80000008','Campos','Vargas','Rosa','999888888',TO_DATE('08-08-1983','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M9','DNI','80000009','Reyes','Herrera','Luis','999999999',TO_DATE('09-09-1977','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M10','DNI','80000010','Salas','Cruz','Patricia','988111111',TO_DATE('10-10-1981','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M11','DNI','80000011','Delgado','Mendoza','Raul','988222222',TO_DATE('11-11-1976','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M12','DNI','80000012','Acosta','Rojas','Elena','988333333',TO_DATE('12-12-1984','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M13','DNI','80000013','Ortega','Ramirez','Fernando','988444444',TO_DATE('13-01-1973','DD-MM-YYYY'),'M');
INSERT INTO tMedico VALUES('M14','DNI','80000014','Paredes','Castro','Daniela','988555555',TO_DATE('14-02-1986','DD-MM-YYYY'),'F');
INSERT INTO tMedico VALUES('M15','DNI','80000015','Quispe','Lopez','Victor','988666666',TO_DATE('15-03-1972','DD-MM-YYYY'),'M');
COMMIT;
-- ESPECIALIDADES
INSERT INTO tEspecialidad VALUES('Esp1','Cardiologia','Corazon');
INSERT INTO tEspecialidad VALUES('Esp2','Pediatria','Ninos');
INSERT INTO tEspecialidad VALUES('Esp3','Dermatologia','Piel');
INSERT INTO tEspecialidad VALUES('Esp4','Neurologia','Sistema nervioso');
INSERT INTO tEspecialidad VALUES('Esp5','Traumatologia','Huesos');
INSERT INTO tEspecialidad VALUES('Esp6','Ginecologia','Salud femenina');
INSERT INTO tEspecialidad VALUES('Esp7','Oftalmologia','Ojos');
INSERT INTO tEspecialidad VALUES('Esp8','Otorrinolaringologia','Oidos nariz garganta');
INSERT INTO tEspecialidad VALUES('Esp9','Oncologia','Cancer');
INSERT INTO tEspecialidad VALUES('Esp10','Endocrinologia','Hormonas');
INSERT INTO tEspecialidad VALUES('Esp11','Urologia','Sistema urinario');
INSERT INTO tEspecialidad VALUES('Esp12','Psiquiatria','Salud mental');
INSERT INTO tEspecialidad VALUES('Esp13','Neumologia','Pulmones');
INSERT INTO tEspecialidad VALUES('Esp14','Reumatologia','Articulaciones');
INSERT INTO tEspecialidad VALUES('Esp15','Gastroenterologia','Sistema digestivo');
COMMIT;
-- ENFERMEDADES
INSERT INTO tEnfermedad VALUES('E1','Hipertension','Presion alta');
INSERT INTO tEnfermedad VALUES('E2','Diabetes','Azucar alta');
INSERT INTO tEnfermedad VALUES('E3','Asma','Problemas respiratorios');
INSERT INTO tEnfermedad VALUES('E4','Gripe','Virus comun');
INSERT INTO tEnfermedad VALUES('E5','Covid-19','Virus respiratorio');
INSERT INTO tEnfermedad VALUES('E6','Artritis','Dolor articular');
INSERT INTO tEnfermedad VALUES('E7','Migraña','Dolor de cabeza');
INSERT INTO tEnfermedad VALUES('E8','Dermatitis','Problema de piel');
INSERT INTO tEnfermedad VALUES('E9','Anemia','Falta de hierro');
INSERT INTO tEnfermedad VALUES('E10','Bronquitis','Inflamacion pulmonar');
INSERT INTO tEnfermedad VALUES('E11','Gastritis','Inflamacion estomacal');
INSERT INTO tEnfermedad VALUES('E12','Depresion','Trastorno mental');
INSERT INTO tEnfermedad VALUES('E13','Cancer','Crecimiento celular anormal');
INSERT INTO tEnfermedad VALUES('E14','Osteoporosis','Huesos debiles');
INSERT INTO tEnfermedad VALUES('E15','Sinusitis','Inflamacion nasal');
COMMIT;
-- DIAGNOSTICOS
INSERT INTO tDiagnostico VALUES('D1',TO_TIMESTAMP('01-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Control','P01','M1');
INSERT INTO tDiagnostico VALUES('D2',TO_TIMESTAMP('02-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Consulta','P02','M2');
INSERT INTO tDiagnostico VALUES('D3',TO_TIMESTAMP('03-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Revisión','P03','M3');
INSERT INTO tDiagnostico VALUES('D4',TO_TIMESTAMP('04-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Chequeo','P04','M4');
INSERT INTO tDiagnostico VALUES('D5',TO_TIMESTAMP('05-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Consulta','P05','M5');
INSERT INTO tDiagnostico VALUES('D6',TO_TIMESTAMP('06-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Chequeo','P06','M6');
INSERT INTO tDiagnostico VALUES('D7',TO_TIMESTAMP('07-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Control','P07','M7');
INSERT INTO tDiagnostico VALUES('D8',TO_TIMESTAMP('08-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Consulta','P08','M8');
INSERT INTO tDiagnostico VALUES('D9',TO_TIMESTAMP('09-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Revisión','P09','M9');
INSERT INTO tDiagnostico VALUES('D10',TO_TIMESTAMP('10-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Chequeo','P10','M10');
INSERT INTO tDiagnostico VALUES('D11',TO_TIMESTAMP('11-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Consulta','P11','M11');
INSERT INTO tDiagnostico VALUES('D12',TO_TIMESTAMP('12-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Control','P12','M12');
INSERT INTO tDiagnostico VALUES('D13',TO_TIMESTAMP('13-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Chequeo','P13','M13');
INSERT INTO tDiagnostico VALUES('D14',TO_TIMESTAMP('14-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Consulta','P14','M14');
INSERT INTO tDiagnostico VALUES('D15',TO_TIMESTAMP('15-01-2022 10:00:00','DD-MM-YYYY HH24:MI:SS'),'Revisión','P15','M15');
COMMIT;
-- Médicos con varias especialidades
INSERT INTO tEspecialidadDelMedico VALUES('EM1','Esp1','M1',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM2','Esp2','M1',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM3','Esp3','M2',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM4','Esp4','M2',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM5','Esp5','M3',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM6','Esp6','M4',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM7','Esp7','M5',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM8','Esp8','M6',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM9','Esp9','M7',SYSDATE);
INSERT INTO tEspecialidadDelMedico VALUES('EM10','Esp10','M8',SYSDATE);
COMMIT;
-- 
INSERT INTO tEnfermedadEnElDiagnostico VALUES('ED1','E1','D1');
INSERT INTO tEnfermedadEnElDiagnostico VALUES('ED2','E2','D2');
INSERT INTO tEnfermedadEnElDiagnostico VALUES('ED3','E3','D3');
INSERT INTO tEnfermedadEnElDiagnostico VALUES('ED4','E4','D4');
INSERT INTO tEnfermedadEnElDiagnostico VALUES('ED5','E5','D5');

COMMIT;

SELECT * FROM tPaciente;
SELECT * FROM tMedico;
SELECT * FROM tEspecialidad;
SELECT * FROM tEnfermedad;
SELECT * FROM tDiagnostico;
SELECT * FROM tEspecialidadDelMedico;
SELECT * FROM tEnfermedadEnElDiagnostico;
