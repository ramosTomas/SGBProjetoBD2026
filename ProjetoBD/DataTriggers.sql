GO
USE ProjetoBD2026;

------------------------------------------------------------------------------------
GO
CREATE OR ALTER TRIGGER sgd.softDelete
ON sgd.documento
INSTEAD OF DELETE
AS
BEGIN
    UPDATE doc
    SET doc.hiden = 1
    FROM sgd.documento AS doc
    INNER JOIN deleted AS del
        ON doc.idDocumento = del.idDocumento;
END;

-- Ver DataSelects