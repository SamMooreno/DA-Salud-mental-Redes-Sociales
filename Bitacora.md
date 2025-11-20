Creación de BD desde .csv con apoyo de Copilot
1. Instalar herramientas necesarias
SQL Server (Express o Developer) y SQL Server Management Studio (SSMS).
VS Code y la extensión "SQL Server (mssql)".
Tener tu archivo .csv listo.
2. Crear la base de datos en SQL Server
Abre SSMS y conéctate a tu servidor local.
Haz clic derecho en "Databases" → "New Database..." → ponle un nombre (ej: SaludMentalDB) → Deja los archivos tal como estan predeterminados -> OK.
3. Crear la tabla según tu CSV
Abre tu .csv en Excel o Bloc de notas y revisa los encabezados (columnas).
En SSMS, haz clic derecho en la base de datos → "New Query".

4. Importar el CSV a la tabla
Opción A: Usando el asistente de importación de SSMS
Haz clic derecho en la base de datos → "Tasks" → "Import Data...".
Fuente: "Flat File Source" → selecciona tu .csv.
Destino: "SQL Server Native Client".
Sigue el asistente, mapea columnas y termina.
Opción B: Usando BULK INSERT (requiere que el archivo esté en el servidor)
Ajusta la ruta y separador si es necesario.
5. Consultar y analizar datos en VS Code
Abre VS Code, instala la extensión "SQL Server (mssql)".
Conéctate a tu base de datos.
Crea un archivo .sql y ejecuta consultas como:
6. Siguientes pasos
Realiza análisis exploratorio: valores nulos, promedios, agrupaciones.

Guarda tus consultas útiles en archivos .sql.

*** Creación de las tablas
PROMPT + INSTRUCCIÓN Correción con copilot
-----------
INSTRUCCIÓN PARA IA:
Crea una tabla llamada Estudiantes con los siguientes campos y tipos EXACTOS:

CREATE TABLE Estudiantes (
    StudentID INT PRIMARY KEY,
    IDRedesSociales NVARCHAR(100),
    Age INT,
    Gender NVARCHAR(20),
    Academic_Level NVARCHAR(50),
    Country NVARCHAR(50),
    Conflicts_Over_Social_Media NVARCHAR(200)
);

No cambies los nombres de los campos. Usa exactamente los nombres y tipos indicados arriba.

*** Se genero el .sql con la IA mediante el prompt
- Coloca el script en un .slq 


CREACIÓN DE LAS TABLAS Y ESQUEMAS
Se crearón 2 Esquemas 
-> Estudiantes 
Datos fijos del estudiante
Único y estático

-> Analitica
Datos que cambian con el tiempo
Ideal para Power BI, ML, mediciones


🟦 ESQUEMA: Estudiantes
📌 Tabla: Estudiantes
Descripción: Contiene los datos generales y fijos de cada estudiante.
Campos:
Student_ID
Age
Gender
Academic_Level
Country
Relationship_Status

🟨 ESQUEMA: Analitica
📌 Tabla: RedesSociales
Descripción: Registra el uso diario de redes sociales así como sus efecto en cada estudiante.
Campos:
RedesSociales_ID
Student_ID
Fecha
Avg_Daily_Usage_Hours
Most_Used_Platform
Conflicts_Over_Social_Media
Addicted_Score

📌 Tabla: SaludMental
Descripción: Registra mediciones de salud mental por fecha.
Campos:
SaludMental_ID
Student_ID
Fecha
Affects_Academic_Performance
Sleep_Hours_Per_Night
Mental_Health_Score

----------------------------------------------
♠ CARGAR DE DATOS -->Bulk Insert<-- ♠
-> Pasos previos
1° Importar cada hoja de excel como archivo | .csv UTF-8
2° Tablas creadas previamente | Deben coincidir con los campos que vas a importar
3° Verificar en NotePad el formato con , como separador

-> Conectarse a la BD Correcta
USE RedesSocialesSaludMental;
GO

-> Comando BULK INSERT
BULK INSERT Esquema.Tabla
FROM 'RutaCompleta\Archivo.csv'
WITH (
    FIELDTERMINATOR = ',',  -- separador de columnas
    ROWTERMINATOR = '\n',   -- salto de línea
    FIRSTROW = 2            -- empieza desde fila 2 (datos)
);

-> Verificar los datos cargados
SELECT TOP 10 * FROM Estudiantes.Estudiantes;
SELECT TOP 10 * FROM Analitica.RedesSociales;
SELECT TOP 10 * FROM Analitica.SaludMental;


---------------------------------------------


