-- ============================================================
-- Wheels Alpes - Entrega 3 - Integracion Oracle APEX -> API -> MongoDB
-- Ejecutar en SQL Workshop > SQL Scripts.
-- La clave real NO se sube a GitHub: reemplazar CAMBIAR_POR_LA_CLAVE
-- por el mismo valor de APEX_API_KEY configurado en Render.
-- ============================================================
CREATE TABLE wa_config (
  clave VARCHAR2(50)  PRIMARY KEY,
  valor VARCHAR2(400) NOT NULL
);

INSERT INTO wa_config (clave, valor) VALUES ('APEX_API_KEY', 'CAMBIAR_POR_LA_CLAVE');
COMMIT;

CREATE OR REPLACE PACKAGE wa_api AS
  -- Puente entre Oracle APEX y la API de MongoDB (Render)
  c_base CONSTANT VARCHAR2(200) := 'https://wheels-alpes-api-qc6d.onrender.com';

  FUNCTION  llamar (p_metodo IN VARCHAR2, p_ruta IN VARCHAR2, p_body IN CLOB DEFAULT NULL) RETURN CLOB;
  FUNCTION  get    (p_ruta IN VARCHAR2) RETURN CLOB;
  PROCEDURE enviar (p_metodo IN VARCHAR2, p_ruta IN VARCHAR2, p_body IN CLOB DEFAULT NULL);
END wa_api;
/

CREATE OR REPLACE PACKAGE BODY wa_api AS

  FUNCTION clave_api RETURN VARCHAR2 IS
    l_valor wa_config.valor%TYPE;
  BEGIN
    SELECT valor INTO l_valor FROM wa_config WHERE clave = 'APEX_API_KEY';
    RETURN l_valor;
  EXCEPTION WHEN NO_DATA_FOUND THEN
    raise_application_error(-20002, 'Falta la clave APEX_API_KEY en la tabla WA_CONFIG');
  END clave_api;

  FUNCTION llamar (p_metodo IN VARCHAR2, p_ruta IN VARCHAR2, p_body IN CLOB DEFAULT NULL) RETURN CLOB IS
    l_resp CLOB;
    l_msg  VARCHAR2(4000);
  BEGIN
    -- Cabeceras: tipo de contenido, usuario autenticado (APP_USER del servidor) y clave privada
    apex_web_service.set_request_headers(
      p_name_01 => 'Content-Type', p_value_01 => 'application/json',
      p_name_02 => 'X-App-User',   p_value_02 => NVL(UPPER(v('APP_USER')), 'PUBLICO'),
      p_name_03 => 'X-API-Key',    p_value_03 => clave_api,
      p_reset   => TRUE);

    l_resp := apex_web_service.make_rest_request(
      p_url              => c_base || p_ruta,
      p_http_method      => p_metodo,
      p_body             => p_body,
      p_transfer_timeout => 120);

    IF apex_web_service.g_status_code IS NULL THEN
      raise_application_error(-20003, 'La API no respondio');
    ELSIF apex_web_service.g_status_code >= 400 THEN
      BEGIN
        SELECT JSON_VALUE(l_resp, '$.detail') INTO l_msg FROM dual;
      EXCEPTION WHEN OTHERS THEN l_msg := NULL;
      END;
      l_msg := NVL(l_msg, DBMS_LOB.SUBSTR(l_resp, 300, 1));
      raise_application_error(-20001, l_msg);
    END IF;
    RETURN l_resp;
  END llamar;

  FUNCTION get (p_ruta IN VARCHAR2) RETURN CLOB IS
  BEGIN
    RETURN llamar('GET', p_ruta);
  END get;

  PROCEDURE enviar (p_metodo IN VARCHAR2, p_ruta IN VARCHAR2, p_body IN CLOB DEFAULT NULL) IS
    l_resp CLOB;
  BEGIN
    l_resp := llamar(p_metodo, p_ruta, p_body);
  END enviar;

END wa_api;
/

-- Zona tarifaria de origen de un viaje: localidad de su primera parada
CREATE OR REPLACE FUNCTION wa_zona_viaje (p_id_viaje NUMBER) RETURN VARCHAR2 IS
  l_loc NUMBER;
BEGIN
  SELECT id_localidad INTO l_loc
    FROM (SELECT id_localidad FROM paradas WHERE id_viaje = p_id_viaje ORDER BY orden_parada)
   WHERE ROWNUM = 1;
  RETURN CASE WHEN l_loc IN (1, 3, 4, 8) THEN 'Zona Norte'
              WHEN l_loc IN (2, 9, 10)   THEN 'Zona Centro'
              WHEN l_loc IN (5, 6, 7)    THEN 'Zona Occidente'
              ELSE 'Sin clasificar' END;
EXCEPTION WHEN NO_DATA_FOUND THEN
  RETURN 'Sin clasificar';
END;
/
