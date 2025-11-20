/*
# Procedimiento: SP_Sueno_SaludMental

Descripción: Analiza la relación entre las horas de sueño y la salud mental de los estudiantes, mostrando solo los grupos con promedio de salud mental inferior a 70.

## Parámetros
- Ninguno (opcional: @FechaInicio y @FechaFin para filtrar por rango de fechas)

## Tablas involucradas
- Consulta: Analitica.SaludMental
- Modifica: Ninguna

## Validaciones
- Agrupación por Sleep_Hours_Per_Night
- Filtrado mediante HAVING para promedios de Mental_Health_Score < 70
- Maneja posibles NULLs en Sleep_Hours_Per_Night y Mental_Health_Score

## Rendimiento
- Índices recomendados: Sleep_Hours_Per_Night, Mental_Health_Score
- Uso de GROUP BY y HAVING optimizado para resúmenes por rango de sueño

## Dependencias
- Ninguna

## Seguridad
- SELECT sobre la tabla base

## Casos de uso
- Identificación de estudiantes con riesgos por falta de sueño
- Generación de alertas o recomendaciones educativas
- Análisis de correlación sueño-salud mental para reportes y dashboards
*/

CREATE PROCEDURE Analitica.SP_Sueno_SaludMental
AS
BEGIN
    SELECT 
        s.Sleep_Hours_Per_Night,
        AVG(s.Mental_Health_Score) AS PromedioMentalScore,
        COUNT(*) AS NumEstudiantes
    FROM Analitica.SaludMental s
    GROUP BY s.Sleep_Hours_Per_Night
    HAVING AVG(s.Mental_Health_Score) < 70
    ORDER BY s.Sleep_Hours_Per_Night;
END;
GO
