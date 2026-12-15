USE ProjetoBD2026;
GO

---------Tabelas associadas a processos---------
BEGIN TRY
    DELETE FROM processo.interveniente_documento;
    DELETE FROM  processo.notificacao_interveniente;
    DELETE FROM  processo.encaminhamento_interveniente;
    DELETE FROM  processo.UO_notificacao;
    DELETE FROM  processo.documento_UO; 
    DELETE FROM  processo.UO_encaminhamento;
    DELETE FROM  processo.tratamento_encaminhamento;
    DELETE FROM  processo.regras_encaminhamento;
    
    PRINT 'Tudos os dados apagados nos processos.'
END TRY
BEGIN CATCH
    PRINT 'Erro - Dados associados a processos não apagadas.'
END CATCH

---------Tabelas associadas a operações---------
BEGIN TRY
    DELETE FROM operacional.preenchimento_documento;
    DELETE FROM operacional.campoPreenchimento;
    DELETE FROM operacional.tipificacao_tratamento;
    DELETE FROM operacional.padraoTratamento;
    
    PRINT 'Tudos os dados nas operações.'
END TRY
BEGIN CATCH
    PRINT 'Erro - Dados associados a operações não apagadas.'
END CATCH

---------Tabelas associadas ao SGD---------
GO
BEGIN TRY
    DROP TRIGGER sgd.softDelete;

    DELETE FROM sgd.interveniente;
    DELETE FROM sgd.notificacao;
    DELETE FROM sgd.unidadeOrganica; 
    DELETE FROM sgd.arquivoDocumental;       
    DELETE FROM sgd.documento;
    DELETE FROM sgd.estado; 
    DELETE FROM sgd.tipificacao;

    PRINT 'Tudos os dados no SGD'
END TRY
BEGIN CATCH
    PRINT 'Erro - Dados associados ao SGD não apagadas.'
END CATCH