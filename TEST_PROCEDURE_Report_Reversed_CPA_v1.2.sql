/*
TEST_PROCEDURE_Report_Reversed_CPA_v1.2.sql
Pruebas mínimas para Report_Reversed_CPA (v1.2 18.12.2026)

Objetivo:
- Validar ejecución básica sobre Snapshot_day_by_day_diff_90days.
- Validar filtros, opciones Meta/Filters y modos Debug.
- Validar mensajes de error por parámetros inválidos.

Notas:
- Solo se muestran diferencias negativas entre fotos diarias consecutivas del mes.
- La primera foto del mes siempre da 0 (no se compara con el mes anterior).
- Una combinación que desaparece de una foto cuenta como 0 ese día.
- Ejecutar primero PROCEDURE_Report_Reversed_CPA_v1.2.sql para crear el SP.
*/

-- 1) Básico: mes actual (default) y mes explícito
CALL Report_Reversed_CPA('');
CALL Report_Reversed_CPA('Month=CM,Meta=No');
CALL Report_Reversed_CPA('Month=LM,Meta=No');

-- 2) Filtros (id o nombre, múltiples valores con ^)
CALL Report_Reversed_CPA('Month=CM,Affiliate=117,Meta=No');
CALL Report_Reversed_CPA('Month=CM,Publisher=10,Meta=No');
CALL Report_Reversed_CPA('Month=CM,Brand=Betsson^Leovegas,Meta=No');

-- 3) Filters: meses limitados a los existentes en Snapshot_day_by_day_diff_90days
CALL Report_Reversed_CPA('Filters=Yes');
SELECT DISTINCT `Month` FROM `Snapshot_day_by_day_diff_90days` ORDER BY `Month` DESC;

-- 4) Debug
CALL Report_Reversed_CPA('Debug=KeyValues');

-- 5) Errores esperados
CALL Report_Reversed_CPA('Month=2020-01');   -- mes sin datos en la tabla
CALL Report_Reversed_CPA('Month=12-2026');   -- formato inválido
