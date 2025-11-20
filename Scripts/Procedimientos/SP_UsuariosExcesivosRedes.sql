/*
# Procedimiento: SP_UsuariosExcesivosRedes

Descripción: Identifica a los 10 estudiantes con mayor uso de redes sociales, categorizando su nivel de riesgo según las horas de uso diario.

## Parámetros
- Ninguno (opcional: @FechaInicio y @FechaFin para filtrar por rango de fechas)

## Tablas involucradas
- Consulta: Estudiantes.Estudiantes, Analitica.RedesSociales
- Modifica: Ninguna

## Validaciones
- Se utiliza TOP 10 para limitar resultados a los estudiantes con mayor uso
- CASE para categorizar NivelRiesgo:
    - ≥8 horas: 'Alto riesgo'
    - 5–7.9 horas: 'Moderado riesgo'
    - <5 horas: 'Bajo riesgo'
- Maneja posibles NULLs en Avg_Daily_Usage_Hours

## Rendimiento
- Join por Student_ID
- Índices recomendados: Student_ID, Avg_Daily_Usage_Hours
- Ordenamiento DESC optimizado para TOP 10

## Dependencias
- Ninguna

## Seguridad
- SELECT sobre tablas base

## Casos de uso
- Identificación de estudiantes con uso excesivo de redes sociales
- Base para alertas y recomendaciones educativas
- Análisis de patrones de consumo y nivel de riesgo
*/

CREATE PROCEDURE Analitica.SP_UsuariosExcesivosRedes
AS
BEGIN
    SELECT TOP 10 
        e.Student_ID,
        e.Gender,
        e.Academic_Level,
        r.Most_Used_Platform,
        r.Avg_Daily_Usage_Hours,
        CASE 
            WHEN r.Avg_Daily_Usage_Hours >= 8 THEN 'Alto riesgo'
            WHEN r.Avg_Daily_Usage_Hours >= 5 THEN 'Moderado riesgo'
            ELSE 'Bajo riesgo'
        END AS NivelRiesgo
    FROM Estudiantes.Estudiantes e
    INNER JOIN Analitica.RedesSociales r
        ON e.Student_ID = r.Student_ID
    ORDER BY r.Avg_Daily_Usage_Hours DESC;
END;
GO
