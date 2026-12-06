-- Datos de prueba (solo desarrollo). Todos los nombres, RTN y correos son ficticios.
-- Las tablas hijas se enlazan por códigos (rtn, codigo) y no por id fijo,
-- así el seed no depende del orden en que IDENTITY asigna los ids.

INSERT INTO clientes (nombre, rtn, telefono, email) VALUES
    ('Clínica San Rafael',      '08019015234567', '2232-4410', 'laboratorio@sanrafael.example'),
    ('Hospital Santa Lucía',    '08019008765432', '2239-1188', 'compras@santalucia.example'),
    ('Aguas del Valle S.A.',    '05019012345678', '2556-7020', 'calidad@aguasdelvalle.example'),
    ('Centro Médico La Paz',    '12019019876543', '2774-3301', 'admin@cmlapaz.example'),
    ('Embotelladora Cristal',   '05019005551234', '2553-9045', 'control@cristal.example');

INSERT INTO tipos_analisis (codigo, nombre, unidad, precio) VALUES
    ('GLU',     'Glucosa',                     'mg/dL',     150.00),
    ('COL',     'Colesterol total',            'mg/dL',     180.00),
    ('TRI',     'Triglicéridos',               'mg/dL',     180.00),
    ('HB',      'Hemoglobina',                 'g/dL',      120.00),
    ('CREA',    'Creatinina',                  'mg/dL',     200.00),
    ('PH-AGUA', 'pH en agua',                  'pH',        250.00),
    ('COLI',    'Coliformes totales en agua',  'UFC/100mL', 450.00),
    ('PB',      'Plomo en agua',               'mg/L',      600.00);

-- 6 completadas, 5 en proceso, 7 recibidas
INSERT INTO muestras (cliente_id, codigo, tipo_muestra, estado, recibida_en, metadata)
SELECT c.id, v.codigo, v.tipo_muestra, v.estado::estado_muestras, now() - v.hace::interval, v.metadata::jsonb
FROM (VALUES
    ('08019015234567', 'M-2026-0001', 'sangre', 'completada', '20 days', '{"ayuno": true, "paciente_edad": 45}'),
    ('08019015234567', 'M-2026-0002', 'sangre', 'completada', '18 days', '{"ayuno": false, "paciente_edad": 61}'),
    ('08019008765432', 'M-2026-0003', 'sangre', 'completada', '15 days', '{"paciente_edad": 33, "urgente": true}'),
    ('05019012345678', 'M-2026-0004', 'agua',   'completada', '14 days', '{"punto_muestreo": "Tanque principal", "temperatura_c": 4}'),
    ('05019005551234', 'M-2026-0005', 'agua',   'completada', '12 days', '{"punto_muestreo": "Línea de envasado 2", "lote": "L-0412"}'),
    ('12019019876543', 'M-2026-0006', 'sangre', 'completada', '10 days', NULL),
    ('08019008765432', 'M-2026-0007', 'sangre', 'en_proceso', '6 days',  '{"ayuno": true, "paciente_edad": 52}'),
    ('05019012345678', 'M-2026-0008', 'agua',   'en_proceso', '5 days',  '{"punto_muestreo": "Pozo 3", "temperatura_c": 6}'),
    ('08019015234567', 'M-2026-0009', 'sangre', 'en_proceso', '4 days',  NULL),
    ('05019005551234', 'M-2026-0010', 'agua',   'en_proceso', '3 days',  '{"punto_muestreo": "Línea de envasado 1", "lote": "L-0419"}'),
    ('12019019876543', 'M-2026-0011', 'sangre', 'en_proceso', '2 days',  '{"paciente_edad": 8, "urgente": true}'),
    ('08019008765432', 'M-2026-0012', 'sangre', 'recibida',   '1 day',   '{"ayuno": true}'),
    ('05019012345678', 'M-2026-0013', 'agua',   'recibida',   '1 day',   '{"punto_muestreo": "Red de distribución, sector norte"}'),
    ('08019015234567', 'M-2026-0014', 'sangre', 'recibida',   '12 hours', NULL),
    ('12019019876543', 'M-2026-0015', 'sangre', 'recibida',   '6 hours', '{"paciente_edad": 70}'),
    ('05019005551234', 'M-2026-0016', 'agua',   'recibida',   '3 hours', '{"lote": "L-0425"}'),
    ('08019008765432', 'M-2026-0017', 'sangre', 'recibida',   '2 hours', '{"ayuno": false}'),
    ('05019012345678', 'M-2026-0018', 'agua',   'recibida',   '1 hour',  '{"punto_muestreo": "Tanque principal", "temperatura_c": 5}')
) AS v(rtn, codigo, tipo_muestra, estado, hace, metadata)
JOIN clientes c ON c.rtn = v.rtn;

-- Una muestra completada tiene todos sus análisis completados;
-- una en proceso tiene al menos uno sin terminar; una recibida no tiene ninguno empezado.
INSERT INTO muestra_analisis (muestra_id, tipo_analisis_id, estado)
SELECT m.id, t.id, v.estado::estado_muestras
FROM (VALUES
    ('M-2026-0001', 'GLU',     'completada'),
    ('M-2026-0001', 'COL',     'completada'),
    ('M-2026-0001', 'TRI',     'completada'),
    ('M-2026-0002', 'GLU',     'completada'),
    ('M-2026-0002', 'HB',      'completada'),
    ('M-2026-0003', 'HB',      'completada'),
    ('M-2026-0003', 'CREA',    'completada'),
    ('M-2026-0004', 'PH-AGUA', 'completada'),
    ('M-2026-0004', 'COLI',    'completada'),
    ('M-2026-0004', 'PB',      'completada'),
    ('M-2026-0005', 'PH-AGUA', 'completada'),
    ('M-2026-0005', 'COLI',    'completada'),
    ('M-2026-0006', 'GLU',     'completada'),
    ('M-2026-0006', 'COL',     'completada'),
    ('M-2026-0006', 'CREA',    'completada'),
    ('M-2026-0007', 'GLU',     'completada'),
    ('M-2026-0007', 'COL',     'en_proceso'),
    ('M-2026-0007', 'TRI',     'en_proceso'),
    ('M-2026-0008', 'PH-AGUA', 'completada'),
    ('M-2026-0008', 'COLI',    'en_proceso'),
    ('M-2026-0009', 'HB',      'en_proceso'),
    ('M-2026-0009', 'CREA',    'recibida'),
    ('M-2026-0010', 'PH-AGUA', 'completada'),
    ('M-2026-0010', 'PB',      'en_proceso'),
    ('M-2026-0011', 'GLU',     'completada'),
    ('M-2026-0011', 'HB',      'en_proceso'),
    ('M-2026-0012', 'GLU',     'recibida'),
    ('M-2026-0012', 'COL',     'recibida'),
    ('M-2026-0013', 'PH-AGUA', 'recibida'),
    ('M-2026-0013', 'COLI',    'recibida'),
    ('M-2026-0013', 'PB',      'recibida'),
    ('M-2026-0014', 'HB',      'recibida'),
    ('M-2026-0015', 'GLU',     'recibida'),
    ('M-2026-0015', 'CREA',    'recibida'),
    ('M-2026-0016', 'COLI',    'recibida'),
    ('M-2026-0017', 'COL',     'recibida'),
    ('M-2026-0017', 'TRI',     'recibida'),
    ('M-2026-0018', 'PH-AGUA', 'recibida'),
    ('M-2026-0018', 'PB',      'recibida')
) AS v(muestra, analisis, estado)
JOIN muestras m       ON m.codigo = v.muestra
JOIN tipos_analisis t ON t.codigo = v.analisis;

-- Un resultado por cada análisis completado (ni más ni menos)
INSERT INTO resultados (muestra_analisis_id, valor, observacion, registrado_en)
SELECT ma.id, v.valor, v.observacion, m.recibida_en + v.despues::interval
FROM (VALUES
    ('M-2026-0001', 'GLU',      98.5,    NULL,                                              '1 day'),
    ('M-2026-0001', 'COL',     212.0,    'Ligeramente elevado',                             '1 day'),
    ('M-2026-0001', 'TRI',     145.0,    NULL,                                              '2 days'),
    ('M-2026-0002', 'GLU',     126.3,    'En rango de diabetes, repetir en ayunas',         '1 day'),
    ('M-2026-0002', 'HB',       13.8,    NULL,                                              '1 day'),
    ('M-2026-0003', 'HB',       11.2,    'Por debajo del rango de referencia',              '6 hours'),
    ('M-2026-0003', 'CREA',      0.95,   NULL,                                              '6 hours'),
    ('M-2026-0004', 'PH-AGUA',   7.2,    NULL,                                              '1 day'),
    ('M-2026-0004', 'COLI',      0,      'Ausencia de coliformes',                          '3 days'),
    ('M-2026-0004', 'PB',        0.0035, 'Dentro del límite permitido',                     '4 days'),
    ('M-2026-0005', 'PH-AGUA',   6.8,    NULL,                                              '1 day'),
    ('M-2026-0005', 'COLI',      2,      'Presencia de coliformes, se recomienda cloración', '3 days'),
    ('M-2026-0006', 'GLU',      88.0,    NULL,                                              '1 day'),
    ('M-2026-0006', 'COL',     175.5,    NULL,                                              '1 day'),
    ('M-2026-0006', 'CREA',      1.12,   NULL,                                              '2 days'),
    ('M-2026-0007', 'GLU',     105.0,    NULL,                                              '1 day'),
    ('M-2026-0008', 'PH-AGUA',   7.5,    NULL,                                              '1 day'),
    ('M-2026-0010', 'PH-AGUA',   7.0,    NULL,                                              '1 day'),
    ('M-2026-0011', 'GLU',      92.4,    NULL,                                              '4 hours')
) AS v(muestra, analisis, valor, observacion, despues)
JOIN muestras m         ON m.codigo = v.muestra
JOIN tipos_analisis t   ON t.codigo = v.analisis
JOIN muestra_analisis ma ON ma.muestra_id = m.id AND ma.tipo_analisis_id = t.id;
