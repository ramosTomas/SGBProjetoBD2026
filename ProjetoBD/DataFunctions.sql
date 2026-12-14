USE ProjetoBD2026;
GO
------------------------------------------------------------------------------------

---------Função que devolve o histórico de um documento pela sua chave---------
/*
GO
CREATE FUNCTION listaDocumentosPorChave(@chave INT)
RETURNS TABLE
AS
RETURN (
    
);
*/

---------Função que devolve o último estado de um documento identificado pela Sua Chave---------

---------Função que devolve a contagem do número total de documentos em cada Estado---------
GO
CREATE OR ALTER FUNCTION sgd.FN_ContarDocumentosPorEstado ()
RETURNS TABLE
AS
RETURN (
    SELECT se.idEstado, se.nomeEstado, COUNT(sd.idDocumento) AS totalDocumentos
    FROM sgd.estado AS se
    LEFT JOIN sgd.documento AS sd
        ON sd.idEstado = se.idEstado
    GROUP BY se.idEstado, se.nomeEstado
);
GO

SELECT * FROM sgd.FN_ContarDocumentosPorEstado ()
    ORDER BY [idEstado];

---------Procedimento que apresenta a lista de todos os documentos que são Confidenciais---------
GO
CREATE OR ALTER PROCEDURE sgd.PRO_ListarDocumentosConfidenciais
AS
BEGIN
    SELECT * FROM sgd.documento
        WHERE confidencial = 1 AND hiden = 0
        ORDER BY idDocumento;
END;
GO

EXEC sgd.PRO_ListarDocumentosConfidenciais;

---------procedimento que apresenta a lista de documentos atualmente a cargo do Departamento Júridico---------
GO
CREATE OR ALTER PROCEDURE sgd.PRO_ListarDocumentosJuridicos
AS
BEGIN
    SELECT sd.idDocumento, sd.nomeDocumento, pd.idUO 
        FROM sgd.documento sd
        INNER JOIN processo.documento_UO pd ON pd.idDocumento = sd.idDocumento
        WHERE pd.idUO = 7;
END;

EXEC sgd.PRO_ListarDocumentosJuridicos;