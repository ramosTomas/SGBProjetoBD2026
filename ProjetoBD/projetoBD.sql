/*
CREATE DATABASE ProjetoBD2026;
GO
*/

USE ProjetoBD2026;
---------Schemas---------
IF SCHEMA_ID('sgd') IS NULL
BEGIN
    EXEC(N'CREATE SCHEMA [sgd];');
END;

IF SCHEMA_ID('operacional') IS NULL
BEGIN
    EXEC('CREATE SCHEMA [operacional];');
END;

IF SCHEMA_ID('processo') IS NULL
BEGIN
    EXEC('CREATE SCHEMA [processo];');
END;

---------Tabelas associadas ao SGD---------
BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.tipificacao (
      idTipificacao INT,
      nomeTificacao VARCHAR(100) NOT NULL,
      
      CONSTRAINT PK_Tipificacao PRIMARY KEY(idTipificacao)
    );

    CREATE TABLE sgd.documento (
      idDocumento INT,
      idTipificacao INT NULL,
      nomeDocumento VARCHAR(100) NOT NULL,
      estado VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Documento PRIMARY KEY(idDocumento),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao) 
        REFERENCES sgd.tipificacao(idTipificacao)
    );

    CREATE TABLE sgd.arquivoDocumental (
      idArquivo INT,
      idDocumento INT NOT NULL,
      morada_local VARCHAR(255) NOT NULL,

      CONSTRAINT PK_Arquivo PRIMARY KEY(idArquivo),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

    CREATE TABLE sgd.unidadeOrganica (
      idUO INT,
      nomeUO VARCHAR(100) NOT NULL,

      CONSTRAINT PK_UnidadeOrganica PRIMARY KEY(idUO)
    );

    CREATE TABLE sgd.notificacao (
      idNotificacao INT,
      idDocumento INT,
      conteudoNotificacao VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Notificacao PRIMARY KEY(idNotificacao),
      CONSTRAINT FK_DocumentoNotificacao FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

    CREATE TABLE sgd.interveniente (
      idInterveniente INT,
      idChefe INT,
      nomeInterveniente VARCHAR(100) NOT NULL,
      cargo VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Interveniente PRIMARY KEY(idInterveniente),
      CONSTRAINT FK_IntervenienteChefe FOREIGN KEY(idChefe)
        REFERENCES sgd.interveniente(idInterveniente)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem nas Tabelas associadas ao SGD.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabelas associadas ao SGD não criadas.'
END CATCH

---------Tabelas associadas a operações---------
BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE operacional.campoPreenchimento (
      idCampo INT,
      idTipificacao INT NOT NULL,
      nomeCampo VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Campo PRIMARY KEY(idCampo),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao)
    );
    
    CREATE TABLE operacional.preenchimento_documento (
      idCampo INT NOT NULL,
      idDocumento INT NOT NULL,
      valorInserido VARCHAR(100) NOT NULL,

      CONSTRAINT FK_Campo FOREIGN KEY(idCampo)
        REFERENCES operacional.campoPreenchimento(idCampo),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

    CREATE TABLE operacional.padraoTratamento (
      idTratamento INT NOT NULL,
      nomeTratamento VARCHAR(100) NOT NULL,

      CONSTRAINT PK_PadraoTratamento PRIMARY KEY(idTratamento)
    );

    CREATE TABLE operacional.tipificacao_tratamento (
      idTipificacao INT NOT NULL,
      idTratamento INT NOT NULL,

      CONSTRAINT FK_TipificacaoTratamento FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao),
      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES operacional.padraoTratamento(idTratamento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem nas Tabelas associadas a operações.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabelas associadas a operações não criadas.'
END CATCH

---------Tabelas associadas a processos---------
BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.regras_encaminhamento (
      idRegra INT NOT NULL,
      conteudoRegra VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Regra PRIMARY KEY(idRegra),
    );

    CREATE TABLE processo.tratamento_encaminhamento (
      idTratamento INT NOT NULL,
      idRegra INT NOT NULL,

      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES operacional.padraoTratamento(idTratamento),
      CONSTRAINT FK_Regra FOREIGN KEY(idRegra) 
        REFERENCES processo.regras_encaminhamento(idRegra)
    );

    CREATE TABLE processo.UO_encaminhamento (
      idUO INT NOT NULL,
      idTratamento INT NOT NULL,

      CONSTRAINT FK_UnidadeOrganica FOREIGN KEY(idUO)
        REFERENCES sgd.unidadeOrganica(idUO),
      CONSTRAINT FK_PadraoTratamentoUo FOREIGN KEY(idTratamento)
        REFERENCES operacional.padraoTratamento(idTratamento)
    );

    CREATE TABLE processo.documento_UO (
      idDocumento INT NOT NULL,
      idUO INT NOT NULL,

      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento),
      CONSTRAINT FK_UnidadeOrganicaDoc FOREIGN KEY(idUO)
        REFERENCES sgd.unidadeOrganica(idUO)
    );
    
    CREATE TABLE processo.UO_notificacao (
      idUO INT NOT NULL,
      idNotificacao INT NOT NULL,

      CONSTRAINT FK_UnidadeOrganicaNotificacao FOREIGN KEY(idUO)
        REFERENCES sgd.unidadeOrganica(idUO),
      CONSTRAINT FK_Notificacao FOREIGN KEY(idNotificacao)
        REFERENCES sgd.notificacao(idNotificacao)
    );

    CREATE TABLE processo.encaminhamento_interveniente (
      idRegra INT NOT NULL,
      idInterveniente INT NOT NULL,
      tipoResponsabilidade VARCHAR(100) NOT NULL,
      dataLimite DATE NULL,

      CONSTRAINT FK_RegraInterveniente FOREIGN KEY(idRegra) 
        REFERENCES processo.regras_encaminhamento(idRegra),
      CONSTRAINT FK_Interveniente FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente)
    );

    CREATE TABLE processo.notificacao_interveniente (
      idNotificacao INT NOT NULL,
      idInterveniente INT NOT NULL,

      CONSTRAINT FK_NotificacaoInterveniente FOREIGN KEY(idNotificacao) 
        REFERENCES sgd.notificacao(idNotificacao),
      CONSTRAINT FK_IntervenienteNotificacao FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente)
    );

    CREATE TABLE processo.interveniente_documento (
      idInterveniente INT NOT NULL,
      idDocumento INT NOT NULL,

      CONSTRAINT FK_IntervenienteDocumento FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente),
      CONSTRAINT FK_DocumentoInterveniente FOREIGN KEY(idDocumento)
        REFERENCES sgd.Documento(idDocumento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem nas Tabelas associadas a processos.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabelas associadas a processos não criadas.'
END CATCH

