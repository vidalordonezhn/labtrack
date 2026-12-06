CREATE TYPE estado_muestras AS ENUM ('recibida', 'en_proceso', 'completada');

CREATE TABLE clientes (
    id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre    VARCHAR(100) NOT NULL,
    rtn       VARCHAR(20)  UNIQUE,
    telefono  VARCHAR(20),
    email     VARCHAR(256),
    creado_en TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE tipos_analisis (
    id     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo VARCHAR(10)   NOT NULL UNIQUE,
    nombre VARCHAR(100)  NOT NULL,
    unidad VARCHAR(20)   NOT NULL,
    precio NUMERIC(10,2) NOT NULL CHECK (precio >= 0)
);

CREATE TABLE muestras (
    id           INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id   INT             NOT NULL REFERENCES clientes(id),
    codigo       VARCHAR(20)     NOT NULL UNIQUE,
    tipo_muestra VARCHAR(50)     NOT NULL,
    estado       estado_muestras NOT NULL DEFAULT 'recibida',
    recibida_en  TIMESTAMPTZ     NOT NULL DEFAULT now(),
    metadata     JSONB
);

-- Postgres no indexa las FK automáticamente
CREATE INDEX ix_muestras_cliente_id ON muestras (cliente_id);

CREATE TABLE muestra_analisis (
    id               INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    muestra_id       INT             NOT NULL REFERENCES muestras(id),
    tipo_analisis_id INT             NOT NULL REFERENCES tipos_analisis(id),
    estado           estado_muestras NOT NULL DEFAULT 'recibida',
    UNIQUE (muestra_id, tipo_analisis_id)
);

CREATE TABLE resultados (
    id                  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    muestra_analisis_id INT           NOT NULL UNIQUE REFERENCES muestra_analisis(id),
    valor               NUMERIC(12,4) NOT NULL,
    observacion         TEXT,
    registrado_en       TIMESTAMPTZ   NOT NULL DEFAULT now()
);
