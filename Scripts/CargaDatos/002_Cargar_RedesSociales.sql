BULK INSERT Analitica.RedesSociales
FROM 'C:\Lia\Cursos\DataAnalist\SaludMentalRedesSociales\RedesSociales.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);