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


------------------------------------------------------------------------------------
GO
CREATE OR ALTER TRIGGER sgd.TR_Documento_InsertNotificacao
ON sgd.documento
AFTER INSERT
AS
BEGIN
    INSERT INTO sgd.notificacao ( idDocumento, idEstado, conteudoNotificacao, mudancaDeEstado )
    SELECT 
        ins.idDocumento, 
        ins.idEstado ,
        CONCAT(
            'Documento "',
            ins.nomeDocumento,
            '" inserido com o estado "',
            COALESCE(se.nomeEstado, 'Desconhecido'),
            '".' ),
        1
    
    FROM inserted AS ins
    LEFT JOIN sgd.estado AS se
        ON se.idEstado = ins.idEstado;
END;
GO