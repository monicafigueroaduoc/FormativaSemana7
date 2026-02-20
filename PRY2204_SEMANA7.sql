--============================================--
-- 1. LIMPIEZA: Borrado de objetos
--============================================--
DROP TABLE TITULACION CASCADE CONSTRAINTS;
DROP TABLE DOMINIO CASCADE CONSTRAINTS;
DROP TABLE PERSONAL CASCADE CONSTRAINTS;
DROP TABLE TITULO CASCADE CONSTRAINTS;
DROP TABLE IDIOMA CASCADE CONSTRAINTS;
DROP TABLE ESTADO_CIVIL CASCADE CONSTRAINTS;
DROP TABLE GENERO CASCADE CONSTRAINTS;
DROP TABLE COMPANIA CASCADE CONSTRAINTS;
DROP TABLE COMUNA CASCADE CONSTRAINTS;
DROP TABLE REGION CASCADE CONSTRAINTS;
DROP SEQUENCE SEQ_COMUNA;
DROP SEQUENCE SEQ_COMPANIA;


--=============================================--
-- 2. CASO 1: CREACION DE TABLAS
--=============================================--

--- Tabla REGION con incremento automatico (Inicia 7, incrementa 2) ---
CREATE TABLE REGION 
    ( 
     id_region     NUMBER GENERATED ALWAYS AS IDENTITY (START WITH 7 INCREMENT BY 2), 
     nombre_region VARCHAR2 (25)  NOT NULL 
    ) 
;

--- Tabla IDIOMA con incremento automatico (Inicia 25, incrementa 3) ---
CREATE TABLE IDIOMA 
    ( 
     id_idioma     NUMBER GENERATED ALWAYS AS IDENTITY (START WITH 25 INCREMENT BY 3), 
     nombre_idioma VARCHAR2 (30)  NOT NULL 
    ) 
;

--- Tabla GENERO ---
CREATE TABLE GENERO 
    ( 
     id_genero          VARCHAR2 (3)  NOT NULL , 
     descripcion_genero VARCHAR2 (25)  NOT NULL 
    ) 
;

--- Tabla ESTADO_CIVIL ---
CREATE TABLE ESTADO_CIVIL 
    ( 
     id_estado_civil          VARCHAR2 (2)  NOT NULL , 
     descripcion_estado_civil VARCHAR2 (25)  NOT NULL 
    ) 
;

--- Tabla TITULO ---
CREATE TABLE TITULO 
    ( 
     id_titulo          VARCHAR2 (3)  NOT NULL , 
     descripcion_titulo VARCHAR2 (60)  NOT NULL 
    ) 
;

--- Tabla COMUNA ---
CREATE TABLE COMUNA 
    ( 
     id_comuna     NUMBER (5)  NOT NULL , 
     comuna_nombre VARCHAR2 (25)  NOT NULL , 
     id_region     NUMBER (5)  NOT NULL 
    ) 
;

--- Tabla COMPANIA ---
CREATE TABLE COMPANIA 
    ( 
     id_empresa     NUMBER (2)  NOT NULL , 
     nombre_empresa VARCHAR2 (25)  NOT NULL , 
     calle          VARCHAR2 (50)  NOT NULL , 
     numeracion     NUMBER (5)  NOT NULL , 
     renta_promedio NUMBER (10)  NOT NULL , 
     pct_aumento    NUMBER (4,3) , 
     id_comuna      NUMBER (5)  NOT NULL , 
     id_region      NUMBER (5)  NOT NULL 
    ) 
;

--- Tabla PERSONAL ---
CREATE TABLE PERSONAL 
    ( 
     rut_persona        NUMBER (8)  NOT NULL , 
     dv_persona         CHAR (1)  NOT NULL , 
     primer_nombre      VARCHAR2 (25)  NOT NULL , 
     segundo_nombre     VARCHAR2 (25) , 
     primer_apellido    VARCHAR2 (25)  NOT NULL , 
     segundo_apellido   VARCHAR2 (25)  NOT NULL , 
     fecha_contratacion DATE  NOT NULL , 
     fecha_nacimiento   DATE  NOT NULL , 
     email              VARCHAR2 (100) , 
     calle              VARCHAR2 (50)  NOT NULL , 
     numeracion         NUMBER (5)  NOT NULL , 
     sueldo             NUMBER (8)  NOT NULL , 
     id_comuna          NUMBER (5)  NOT NULL , 
     id_region          NUMBER (5)  NOT NULL , 
     id_genero          VARCHAR2 (3) , 
     id_estado_civil    VARCHAR2 (2) , 
     id_empresa         NUMBER (2)  NOT NULL , 
     encargado_rut      NUMBER (8) 
    ) 
;

--- Tabla DOMINIO (Relacion PERSONAL e IDIOMA)---
CREATE TABLE DOMINIO 
    ( 
     nivel                VARCHAR2 (25)  NOT NULL , 
     PERSONAL_rut_persona NUMBER (8)  NOT NULL , 
     IDIOMA_id_idioma     NUMBER (3)  NOT NULL 
    ) 
;

-- Tabla TITULACION (Relacion PERSONAL y TITULO)
CREATE TABLE TITULACION 
    ( 
     id_titulo        VARCHAR2 (3)  NOT NULL , 
     rut_persona      NUMBER (8)  NOT NULL , 
     fecha_titulacion DATE  NOT NULL 
    ) 
;


---================================================---
-- 3. CASO 1: CREACION DE SECUENCIAS --
---================================================---

--- Secuencia para Comuna (Inicia 1101, aumenta 6) ---
CREATE SEQUENCE SEQ_COMUNA START WITH 1101 INCREMENT BY 6;

--- Secuencia para Compañia (Inicia 10, aumenta 5) ---
CREATE SEQUENCE SEQ_COMPANIA START WITH 10 INCREMENT BY 5;


--==================================================--
-- 4. CASO 1: RESTRICCIONES Y REGLAS DE NEGOCIOS
--==================================================--

--- 4.1. LLAVES PRIMARIAS (PK) ---
--- Se definen los identificadores unicos de cada tabla ---
ALTER TABLE REGION 
    ADD CONSTRAINT PK_REGION PRIMARY KEY ( id_region ) ;
    
ALTER TABLE IDIOMA 
    ADD CONSTRAINT PK_IDIOMA PRIMARY KEY ( id_idioma ) ;

ALTER TABLE GENERO 
    ADD CONSTRAINT PK_GENERO PRIMARY KEY ( id_genero ) ;
    
ALTER TABLE ESTADO_CIVIL 
    ADD CONSTRAINT PK_ESTADO_CIVIL PRIMARY KEY ( id_estado_civil ) ;
    
ALTER TABLE TITULO 
    ADD CONSTRAINT PK_TITULO PRIMARY KEY ( id_titulo ) ;
            
ALTER TABLE COMUNA 
    ADD CONSTRAINT PK_COMUNA PRIMARY KEY ( id_comuna, id_region ) ;
    
ALTER TABLE COMPANIA 
    ADD CONSTRAINT PK_COMPANIA PRIMARY KEY ( id_empresa ) ;   
    
ALTER TABLE PERSONAL 
    ADD CONSTRAINT PK_PERSONAL PRIMARY KEY ( rut_persona ) ;     
    
ALTER TABLE DOMINIO 
    ADD CONSTRAINT PK_DOMINIO PRIMARY KEY ( PERSONAL_rut_persona, IDIOMA_id_idioma ) ;  
    
ALTER TABLE TITULACION 
    ADD CONSTRAINT PK_TITULACION PRIMARY KEY ( rut_persona, id_titulo ) ;
    

--- 4.2. LLAVES FORANEAS (FK) ---  
-- Se establecen las relaciones entre tablas --

-- Relacion Comuna -> Region --
ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

-- Relacion Compañia -> Comuna --
ALTER TABLE COMPANIA 
    ADD CONSTRAINT COMP_COMUNA_FK FOREIGN KEY 
    ( 
     id_comuna,
     id_region
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna,
     id_region
    ) 
;

-- Relaciones de la tabla Personal --
ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_COMPANIA_FK FOREIGN KEY 
    ( 
     id_empresa
    ) 
    REFERENCES COMPANIA 
    ( 
     id_empresa
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_COMUNA_FK FOREIGN KEY 
    ( 
     id_comuna,
     id_region
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna,
     id_region
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_GENERO_FK FOREIGN KEY 
    ( 
     id_genero
    ) 
    REFERENCES GENERO 
    ( 
     id_genero
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_ESTADO_CIVIL_FK FOREIGN KEY 
    ( 
     id_estado_civil
    ) 
    REFERENCES ESTADO_CIVIL 
    ( 
     id_estado_civil
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_JEFE_FK FOREIGN KEY 
    ( 
     encargado_rut
    ) 
    REFERENCES PERSONAL 
    ( 
     rut_persona
    ) 
;

-- Relaciones de dominio e idioma --

ALTER TABLE DOMINIO 
    ADD CONSTRAINT DOMI_PERS_FK FOREIGN KEY 
    ( 
     PERSONAL_rut_persona
    ) 
    REFERENCES PERSONAL 
    ( 
     rut_persona
    ) 
;

ALTER TABLE DOMINIO 
    ADD CONSTRAINT DOMI_IDIO_FK FOREIGN KEY 
    ( 
     IDIOMA_id_idioma
    ) 
    REFERENCES IDIOMA 
    ( 
     id_idioma
    ) 
;

-- Relaciones de Titulacion --
ALTER TABLE TITULACION 
    ADD CONSTRAINT TITU_PERS_FK FOREIGN KEY 
    ( 
     rut_persona
    ) 
    REFERENCES PERSONAL 
    ( 
     rut_persona
    ) 
;

ALTER TABLE TITULACION 
    ADD CONSTRAINT TITU_TITU_FK FOREIGN KEY 
    ( 
     id_titulo
    ) 
    REFERENCES TITULO 
    ( 
     id_titulo
    ) 
;

    
--- 4.3. REGLAS DE NEGOCIOS ESPECIFICAS (UNIQUE y CHECK)---    

-- El nombre de la empresa debe ser unico --
ALTER TABLE COMPANIA 
    ADD CONSTRAINT COMPANIA_nombre_empresa_UN UNIQUE ( nombre_empresa ) ;
    
-- El correo del personal debe ser unico ---
ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_EMAIL_UNQ UNIQUE (email);
    
-- El sueldo base no puede ser inferior a $450.000 Fase 3) --
ALTER TABLE PERSONAL
    ADD CONSTRAINT PERS_SUELDO_MIN_CHK CHECK (sueldo >= 450000);
    
-- Validacion de formato para el Digito Verificador (0-9 o K)
ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERS_DV_VAL_CHK
    CHECK (UPPER(dv_persona) IN ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'K'));
    
    

--============================================================================--
-- 5. CASO 3: POBLAMIENTO DE DATOS (INSERT)
--============================================================================--

--- 5.1. Tablas maestras (IDENTITY) ---
-- REGION: Generara IDs 7, 9, 11 --
INSERT INTO REGION (nombre_region) VALUES ('Arica y Parinacota');
INSERT INTO REGION (nombre_region) VALUES ('Metropolitana de Santiago');
INSERT INTO REGION (nombre_region) VALUES ('Araucania');

-- IDIOMA: Generara IDs 25, 28, 31, 34, 37 --
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Ingles');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Chino');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Aleman');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Espanol');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Frances');


--- 5.2. Tabla COMUNA (SEQUENCE) ---
-- Generara IDs 1101, 1107, 1113 --
INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Arica', 7);
INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Santiago', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Temuco', 11);


--- 5.3. Tabla COMPANIA (SEQUENCE) ---
-- Generara IDs 10, 15, 20, 25, 30, 35, 40, 45, 50, 55 --
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'CCyRojas', 'Amapolas', 506, 1857000, 0.5, 1101, 7);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'SenTTy', 'Los Alamos', 3490, 897000, 0.025, 1101, 7);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'Praxia LTDA', 'Las Camelias', 11098, 2157000, 0.035, 1107, 9);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'TIC spa', 'FLORES S.A.', 4357, 857000, NULL, 1107, 9);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'SANTANA LTDA', 'AVDA VIC. MACKENA', 106, 757000, 0.015, 1101, 7);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'FLORES Y ASOCIADOS', 'PEDRO LATORRE', 557, 589000, 0.015, 1107, 9);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'J.A. HOFFMAN', 'LATINA D.32', 509, 1857000, 0.025, 1113, 11);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'CAGLIARI D.', 'ALAMEDA', 206, 1857000, NULL, 1107, 9);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'Rojas HNOS LTDA', 'SUCRE', 106, 957000, 0.005, 1113, 11);
INSERT INTO COMPANIA VALUES (SEQ_COMPANIA.NEXTVAL, 'FRIENDS P. S.A', 'SUECIA', 506, 857000, 0.015, 1113, 11);

COMMIT;


--============================================================================--
-- INFORME 1: Simulacion de Renta Promedio
--============================================================================--
SELECT
    nombre_empresa AS "Nombre Empresa",
    calle || ' ' || numeracion AS "Direccion",
    renta_promedio AS "Renta Promedio",
    renta_promedio + (renta_promedio * pct_aumento) AS "Simulacion de Renta"
FROM COMPANIA
ORDER BY "Renta Promedio" DESC, "Nombre Empresa" ASC;


--============================================================================--
-- INFORME 2: Nueva simulacion renta promedio
--============================================================================--
SELECT
    id_empresa AS "CODIGO",
    nombre_empresa AS "EMPRESA",
    renta_promedio AS "PROM RENTA ACTUAL",
    pct_aumento + 0.15 AS "PCT AUMENTO EN 15%",
    renta_promedio * (pct_aumento + 0.15) AS "RENTA AUMENTADA"
FROM COMPANIA
ORDER BY renta_promedio ASC, nombre_empresa DESC;


    
    










   




































