/*
SP: Distribución de Addicted_Score por género y país
Descripción: Analiza cómo varía el nivel de adicción entre estudiantes según género y país,
lo que permite identificar poblaciones más vulnerables.
*/
CREATE PROCEDURE Analitica.SP_Adiccion_Genero_Pais
AS
BEGIN
    SELECT 
        e.Gender,
        e.Country,
        COUNT(*) AS Num_Estudiantes,
        AVG(r.Addicted_Score) AS PromedioAdiccion
    FROM Estudiantes.Estudiantes e
    INNER JOIN Analitica.RedesSociales r
        ON e.Student_ID = r.Student_ID
    GROUP BY e.Gender, e.Country
    ORDER BY PromedioAdiccion DESC;
END;
GO
