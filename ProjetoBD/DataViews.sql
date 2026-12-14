GO
USE ProjetoBD2026;

------------------------------------------------------------------------------------

---------View sobre documentos em estado Arquivado---------

GO
BEGIN TRY
    BEGIN TRANSACTION
        EXEC('
            CREATE VIEW sgd.viewDocumentosArquivados AS
            SELECT * FROM sgd.documento
            WHERE idEstado = 7
        ')
    COMMIT TRANSACTION
    PRINT 'Tudo bem na criação da View 1.'
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro durante a criação da View 1.'
END CATCH

GO
SELECT * FROM sgd.viewDocumentosArquivados

------------------------------------------------------------------------------------

---------View sobre documentos inseridos nos últimos 30 dias---------

GO
BEGIN TRY
    BEGIN TRANSACTION
        EXEC('
            CREATE VIEW sgd.viewDocumentosUltimos30Dias AS
            SELECT * FROM sgd.documento
            WHERE DATEDIFF(DAY, dataInsercao, GETDATE()) < 30 
        ')
    COMMIT TRANSACTION
    PRINT 'Tudo bem na criação da View 2.'
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro durante a criação da View 2.'
END CATCH

GO
SELECT * FROM sgd.viewDocumentosUltimos30Dias;

------------------------------------------------------------------------------------

---------View sobre documentos do tipo: Certidão de Nascimento---------

GO
BEGIN TRY
    BEGIN TRANSACTION
        EXEC('
            CREATE VIEW sgd.viewDocumentosCertidãoNascimento AS
            SELECT * FROM sgd.documento
            WHERE idTipificacao = 11
        ')
    COMMIT TRANSACTION
    PRINT 'Tudo bem na criação da View 3.'
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro durante a criação da View 3.'
END CATCH

GO
SELECT * FROM sgd.viewDocumentosCertidãoNascimento

------------------------------------------------------------------------------------

---------View sobre documentos a cargo do Departamento Financeiro---------

GO
BEGIN TRY
    BEGIN TRANSACTION 
        EXEC('
            CREATE VIEW sgd.viewDocumentoDepartFinanceiro AS
            SELECT uo.idUO, uo.nomeUO, d.idDocumento, d.idTipificacao, d.idEstado, d.nomeDocumento
            FROM sgd.unidadeOrganica uo
            INNER JOIN processo.documento_UO duo ON uo.idUO = duo.idUO
            INNER JOIN sgd.documento d ON d.idDocumento = duo.idDocumento
            WHERE uo.idUO = 2
        ')
    COMMIT TRANSACTION
    PRINT 'Tudo bem na criação da View 4.'
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro durante a criação da View 4.'
END CATCH

GO
SELECT * FROM sgd.viewDocumentoDepartFinanceiro

