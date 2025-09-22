--Eliminaremos las tablas si ya existen

DROP TABLE DETALLE_RECETA CASCADE CONSTRAINTS ;
DROP TABLE TIPO_RECETA CASCADE CONSTRAINTS ;
DROP TABLE RECETA CASCADE CONSTRAINTS ;
DROP TABLE DIAGNOSTICO CASCADE CONSTRAINTS ;
DROP TABLE DIGITADOR CASCADE CONSTRAINTS ;
DROP TABLE DIRECCION CASCADE CONSTRAINTS ;
DROP TABLE PACIENTE CASCADE CONSTRAINTS ;
DROP TABLE MEDICO CASCADE CONSTRAINTS ;
DROP TABLE MEDICAMENTO CASCADE CONSTRAINTS ;
DROP TABLE TIPO_MEDICAMENTO CASCADE CONSTRAINTS ;
DROP TABLE ESPECIALIDAD CASCADE CONSTRAINTS ;
DROP TABLE METODO_PAGO CASCADE CONSTRAINTS ;
DROP TABLE PAGO CASCADE CONSTRAINTS ;
DROP TABLE CIUDAD CASCADE CONSTRAINTS ;
DROP TABLE COMUNA CASCADE CONSTRAINTS ;
DROP TABLE REGION CASCADE CONSTRAINTS ;
DROP TABLE BANCO CASCADE CONSTRAINTS ;

CREATE TABLE BANCO 
    ( 
     cod_banco NUMBER (2)  NOT NULL , 
     nom_banco VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE BANCO 
    ADD CONSTRAINT BANCO_PK PRIMARY KEY ( cod_banco ) ;

CREATE TABLE CIUDAD 
    ( 
     id_ciudad  VARCHAR2 (15)  NOT NULL , 
     nom_ciudad VARCHAR2 (50)  NOT NULL , 
     id_com     NUMBER NOT NULL 
    ) 
;

ALTER TABLE CIUDAD 
    ADD CONSTRAINT CIUDAD_PK PRIMARY KEY ( id_ciudad ) ;
    

CREATE TABLE COMUNA 
    ( 
     id_com    NUMBER GENERATED ALWAYS AS IDENTITY (START WITH 1101 INCREMENT BY 1) PRIMARY KEY, 
     nom_com   VARCHAR2 (50)  NOT NULL , 
     id_region VARCHAR2 (15)  NOT NULL 
    ) 
;

CREATE TABLE DETALLE_RECETA 
    ( 
     id_det    VARCHAR2 (15)  NOT NULL , 
     cant_det  VARCHAR2 (25)  NOT NULL , 
     dosis_det VARCHAR2 (50)  NOT NULL , 
     cod_rec   NUMBER (7) , 
     cod_medi  NUMBER (7)  NOT NULL 
    ) 
;

ALTER TABLE DETALLE_RECETA 
    ADD CONSTRAINT DET_RECETA_PK PRIMARY KEY ( id_det ) ;

CREATE TABLE DIAGNOSTICO 
    ( 
     cod_diag NUMBER (3)  NOT NULL , 
     nom_diag VARCHAR2 (25)  NOT NULL , 
     cod_rec  NUMBER (7)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX DIAGNOSTICO__IDX ON DIAGNOSTICO 
    ( 
     cod_rec ASC 
    ) 
;

ALTER TABLE DIAGNOSTICO 
    ADD CONSTRAINT DIAG_PK PRIMARY KEY ( cod_diag ) ;

CREATE TABLE DIGITADOR 
    ( 
     id_digi   VARCHAR2 (15)  NOT NULL PRIMARY KEY , 
     rut_digi  NUMBER (8)  NOT NULL , 
     dv_digi   VARCHAR2 (1)  NOT NULL , 
     nom_digi  VARCHAR2 (25)  NOT NULL , 
     ap_p_digi CHAR (25)  NOT NULL , 
     ap_m_digi CHAR (25)  NOT NULL 
    ) 
;
    
ALTER TABLE DIGITADOR
    ADD CONSTRAINT DIGITADOR_DV_CK CHECK (REGEXP_LIKE(dv_digi, '^[0-9K]$')) ;

CREATE TABLE DIRECCION 
    ( 
     id_direccion VARCHAR2 (15)  NOT NULL , 
     calle        VARCHAR2 (50)  NOT NULL , 
     numero       NUMBER (10) , 
     id_ciudad    VARCHAR2 (15)  NOT NULL , 
     id_pac       VARCHAR2 (15)  NOT NULL 
    ) 
;

ALTER TABLE DIRECCION 
    ADD CONSTRAINT DIREC_PK PRIMARY KEY ( id_direccion ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
     nom_espec       VARCHAR2 (25)  NOT NULL 
    ) 
;

CREATE TABLE MEDICAMENTO 
    ( 
     cod_medi     NUMBER (7)  NOT NULL , 
     nom_medi     VARCHAR2 (25)  NOT NULL , 
     via_admin    VARCHAR2 (30)  NOT NULL , 
     dosis_recom  VARCHAR2 (25)  NOT NULL , 
     stock_disp   NUMBER (6)  NOT NULL , 
     id_tipo_medi VARCHAR2 (15)  NOT NULL 
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDIC_PK PRIMARY KEY ( cod_medi ) ;
    
ALTER TABLE MEDICAMENTO
    ADD precio_unit NUMBER(10,2)
    CHECK (precio_unit BETWEEN 1000 AND 2000000) ;

CREATE TABLE MEDICO 
    ( 
     id_med          VARCHAR2 (15)  NOT NULL , 
     rut_med         NUMBER (8)  NOT NULL , 
     dv_med          VARCHAR2 (1)  NOT NULL , 
     nom_med         CHAR (25)  NOT NULL , 
     ap_p_med        CHAR (25)  NOT NULL , 
     ap_m_med        CHAR (25)  NOT NULL , 
     num_tel         VARCHAR2 (15)  NOT NULL , 
     id_especialidad NUMBER (3)  NOT NULL 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( id_med ) ;
    
ALTER TABLE MEDICO
    ADD CONSTRAINT MEDICO_TEL_UK UNIQUE (num_tel) ;
    
ALTER TABLE MEDICO
    ADD CONSTRAINT MEDICO_DV_CK CHECK (REGEXP_LIKE(dv_med, '^[0-9K]$')) ;

CREATE TABLE METODO_PAGO 
    ( 
     id_met_pago  VARCHAR2 (15)  NOT NULL , 
     nom_met_pago VARCHAR2 (30)  NOT NULL , 
     cod_banco    NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE METODO_PAGO 
    ADD CONSTRAINT METODO_PAGO_PK PRIMARY KEY ( id_met_pago ) ;
    
ALTER TABLE METODO_PAGO
    ADD CONSTRAINT METODO_PAGO_CK CHECK (nom_met_pago IN('EFECTIVO','TARJETA','TRANSFERENCIA')) ;

CREATE TABLE PACIENTE 
    ( 
     id_pac   VARCHAR2 (15)  NOT NULL , 
     rut_pac  NUMBER (8)  NOT NULL , 
     dv_pac   VARCHAR2 (1)  NOT NULL , 
     nom_pac  CHAR (25)  NOT NULL , 
     ap_p_pac CHAR (25)  NOT NULL , 
     ap_m_pac CHAR (25)  NOT NULL , 
     edad_pac DATE  NOT NULL 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( id_pac ) ;
    
ALTER TABLE PACIENTE
    ADD CONSTRAINT PACIENTE_DV_CK CHECK (REGEXP_LIKE(dv_pac, '^[0-9K]$')) ;
    
ALTER TABLE PACIENTE
    DROP COLUMN edad_pac;
    
ALTER TABLE PACIENTE
    ADD fecha_nac DATE NOT NULL ;

CREATE TABLE PAGO 
    ( 
     cod_boleta  NUMBER (6)  NOT NULL , 
     fecha_pago  DATE  NOT NULL , 
     monto_total NUMBER (6)  NOT NULL , 
     cod_rec     NUMBER (7) , 
     id_met_pago VARCHAR2 (15)  NOT NULL 
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_PK PRIMARY KEY ( cod_boleta ) ;

CREATE TABLE RECETA 
    ( 
     cod_rec      NUMBER (7)  NOT NULL , 
     fecha_emi    DATE  NOT NULL , 
     durac_tratam VARCHAR2 (20) , 
     obs          VARCHAR2 (500) , 
     id_med       VARCHAR2 (15)  NOT NULL , 
     id_tipo_rec  VARCHAR2 (15)  NOT NULL , 
     id_digi      VARCHAR2 (15)  NOT NULL , 
     cod_diag     NUMBER (3)  NOT NULL , 
     id_pac       VARCHAR2 (15)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX RECETA__IDX ON RECETA 
    ( 
     cod_diag ASC 
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_PK PRIMARY KEY ( cod_rec ) ;

CREATE TABLE REGION 
    ( 
     id_region  VARCHAR2 (15)  NOT NULL , 
     nom_region VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE TIPO_MEDICAMENTO 
    ( 
     id_tipo_medi  VARCHAR2 (15)  NOT NULL , 
     nom_tipo_medi VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_MEDICAMENTO 
    ADD CONSTRAINT TIPO_MEDIC_PK PRIMARY KEY ( id_tipo_medi ) ;

CREATE TABLE TIPO_RECETA 
    ( 
     id_tipo_rec  VARCHAR2 (15)  NOT NULL , 
     nom_tipo_rec VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_RECETA 
    ADD CONSTRAINT TIPO_RECETA_PK PRIMARY KEY ( id_tipo_rec ) ;

ALTER TABLE CIUDAD 
    ADD CONSTRAINT CIUDAD_COM_FK FOREIGN KEY 
    ( 
     id_com
    ) 
    REFERENCES COMUNA 
    ( 
     id_com
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COM_REGION_FK FOREIGN KEY 
    ( 
     id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE DETALLE_RECETA 
    ADD CONSTRAINT DETALLE_RECETA_MEDICAMENTO_FK FOREIGN KEY 
    ( 
     cod_medi
    ) 
    REFERENCES MEDICAMENTO 
    ( 
     cod_medi
    ) 
;

ALTER TABLE DETALLE_RECETA 
    ADD CONSTRAINT DETALLE_RECETA_RECETA_FK FOREIGN KEY 
    ( 
     cod_rec
    ) 
    REFERENCES RECETA 
    ( 
     cod_rec
    ) 
;

ALTER TABLE DIAGNOSTICO 
    ADD CONSTRAINT DIAG_RECETA_FK FOREIGN KEY 
    ( 
     cod_rec
    ) 
    REFERENCES RECETA 
    ( 
     cod_rec
    ) 
;

ALTER TABLE DIRECCION 
    ADD CONSTRAINT DIREC_CIUDAD_FK FOREIGN KEY 
    ( 
     id_ciudad
    ) 
    REFERENCES CIUDAD 
    ( 
     id_ciudad
    ) 
;

ALTER TABLE DIRECCION 
    ADD CONSTRAINT DIREC_PACIENTE_FK FOREIGN KEY 
    ( 
     id_pac
    ) 
    REFERENCES PACIENTE 
    ( 
     id_pac
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDIC_TIPO_MEDIC_FK FOREIGN KEY 
    ( 
     id_tipo_medi
    ) 
    REFERENCES TIPO_MEDICAMENTO 
    ( 
     id_tipo_medi
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPEC_FK FOREIGN KEY 
    ( 
     id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE METODO_PAGO 
    ADD CONSTRAINT METODO_PAGO_BANCO_FK FOREIGN KEY 
    ( 
     cod_banco
    ) 
    REFERENCES BANCO 
    ( 
     cod_banco
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_MET_PAGO_FK FOREIGN KEY 
    ( 
     id_met_pago
    ) 
    REFERENCES METODO_PAGO 
    ( 
     id_met_pago
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_RECETA_FK FOREIGN KEY 
    ( 
     cod_rec
    ) 
    REFERENCES RECETA 
    ( 
     cod_rec
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_DIAG_FK FOREIGN KEY 
    ( 
     cod_diag
    ) 
    REFERENCES DIAGNOSTICO 
    ( 
     cod_diag
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_DIGI_FK FOREIGN KEY 
    ( 
     id_digi
    ) 
    REFERENCES DIGITADOR 
    ( 
     id_digi
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_MEDICO_FK FOREIGN KEY 
    ( 
     id_med
    ) 
    REFERENCES MEDICO 
    ( 
     id_med
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_PACIENTE_FK FOREIGN KEY 
    ( 
     id_pac
    ) 
    REFERENCES PACIENTE 
    ( 
     id_pac
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_TIPO_REC_FK FOREIGN KEY 
    ( 
     id_tipo_rec
    ) 
    REFERENCES TIPO_RECETA 
    ( 
     id_tipo_rec
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            17
-- CREATE INDEX                             2
-- ALTER TABLE                             34
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0