USE ProjetoBD2026;
GO

---------Tabelas associadas a processos---------
BEGIN TRY
    DROP TABLE processo.interveniente_documento;
    DROP TABLE processo.notificacao_interveniente;
    DROP TABLE processo.encaminhamento_interveniente;
    DROP TABLE processo.UO_notificacao;
    DROP TABLE processo.documento_UO; 
    DROP TABLE processo.UO_encaminhamento;
    DROP TABLE processo.tratamento_encaminhamento;
    DROP TABLE processo.regras_encaminhamento;
    
    PRINT 'Tudo apagado nos processos.'
END TRY
BEGIN CATCH
    PRINT 'Erro - Tabelas associadas a processos não apagadas.'
END CATCH
---------Tabelas associadas a operações---------
BEGIN TRY
    DROP TABLE operacional.preenchimento_documento;
    DROP TABLE operacional.campoPreenchimento;
    DROP TABLE operacional.tipificacao_tratamento;
    DROP TABLE operacional.padraoTratamento;
    
    PRINT 'Tudo apagado nas operações.'
END TRY
BEGIN CATCH
    PRINT 'Erro - Tabelas associadas a operações não apagadas.'
END CATCH
---------Tabelas associadas ao SGD---------
GO
BEGIN TRY
    DROP TABLE sgd.interveniente;
    DROP TABLE sgd.notificacao;
    DROP TABLE sgd.unidadeOrganica; 
    DROP TABLE sgd.arquivoDocumental;       
    DROP TABLE sgd.documento;
    DROP TABLE sgd.estado; 
    DROP TABLE sgd.tipificacao;

    PRINT 'Tudo apagado no SGD'
END TRY
BEGIN CATCH
    PRINT 'Erro - Tabelas associadas ao SGD não apagadas.'
END CATCH

---------Tabelas associadas as views---------
GO
BEGIN TRY
    DROP VIEW sgd.viewDocumentosArquivados;
    DROP VIEW sgd.viewDocumentosUltimos30Dias;
    DROP VIEW sgd.viewDocumentosCertidãoNascimento; 
    DROP VIEW sgd.viewDocumentoDepartFinanceiro;       

    PRINT 'Tudo apagado nas views'
END TRY
BEGIN CATCH
    PRINT 'Erro - Tabelas associadas as views não apagadas.'
END CATCH

-- Presentes Schemas
/*
SELECT * FROM sys.schemas
    WHERE name NOT LIKE 'db_%';
*/
-- Presentes Tabelas
SELECT * FROM INFORMATION_SCHEMA.TABLES;

