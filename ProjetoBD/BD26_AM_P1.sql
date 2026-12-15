IF DB_ID('ProjetoBD2026') IS NULL
BEGIN
    CREATE DATABASE [ProjetoBD2026];
END;

GO
USE ProjetoBD2026;

------------------------------------------------------------------------------------

---------Schemas---------
IF SCHEMA_ID('sgd') IS NULL
BEGIN
    EXEC('CREATE SCHEMA [sgd];');
END;

IF SCHEMA_ID('operacional') IS NULL
BEGIN
    EXEC('CREATE SCHEMA [operacional];');
END;

IF SCHEMA_ID('processo') IS NULL
BEGIN
    EXEC('CREATE SCHEMA [processo];');
END;

------------------------------------------------------------------------------------

---------Tabelas associadas ao SGD---------
GO
BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.tipificacao (
      idTipificacao INT,
      nomeTificacao VARCHAR(100) NOT NULL UNIQUE,
      
      CONSTRAINT PK_Tipificacao PRIMARY KEY(idTipificacao)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela tipificação.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela tipificação não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.estado (
      idEstado INT,
      nomeEstado VARCHAR(100) NOT NULL UNIQUE,

      CONSTRAINT PK_Estado PRIMARY KEY(idEstado)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela estado.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela estado não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.documento (
      idDocumento INT,
      idTipificacao INT NULL,
      idEstado INT NOT NULL,
      nomeDocumento VARCHAR(100) NOT NULL UNIQUE,
      descricao VARCHAR(100) NOT NULL,
      dataCriacao DATE NOT NULL DEFAULT '01-01-2020',
      dataInsercao DATETIME NOT NULL DEFAULT GETDATE(),
      confidencial BIT NOT NULL DEFAULT 0,
      hiden BIT NOT NULL DEFAULT 0,

      CONSTRAINT PK_Documento PRIMARY KEY(idDocumento),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao) 
        REFERENCES sgd.tipificacao(idTipificacao),
      CONSTRAINT FK_EstadoDocumento FOREIGN KEY(idEstado) 
        REFERENCES sgd.estado(idEstado),
      CONSTRAINT CHEK_descricao CHECK(descricao <> ''),
      CONSTRAINT CHEK_dataCriacao CHECK(dataCriacao = '01-01-2020')
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela documento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela documento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.arquivoDocumental (
      idArquivo INT,
      idDocumento INT NOT NULL,
      morada_local VARCHAR(255) NOT NULL,
      sala VARCHAR(100) NOT NULL,
      arquivo VARCHAR(100) NOT NULL,
      seccao VARCHAR(100) NOT NULL 

      CONSTRAINT PK_Arquivo PRIMARY KEY(idArquivo),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela arquivoDocumental.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela arquivoDocumental não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.unidadeOrganica (
      idUO INT,
      nomeUO VARCHAR(100) NOT NULL UNIQUE,

      CONSTRAINT PK_UnidadeOrganica PRIMARY KEY(idUO)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela unidadeOrganica.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela unidadeOrganica não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE sgd.notificacao (
      idNotificacao INT IDENTITY(1,1),
      idDocumento INT,
      idEstado INT NULL,
      mudancaDeEstado BIT NOT NULL DEFAULT 0,
      conteudoNotificacao VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Notificacao PRIMARY KEY(idNotificacao),
      CONSTRAINT FK_DocumentoNotificacao FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento),
      CONSTRAINT FK_EstadoNotificacao FOREIGN KEY (idEstado)
        REFERENCES sgd.estado(idEstado)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela notificacao.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela notificacao não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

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
  PRINT 'Tudo bem na tabela interveniente.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela interveniente não criada.'
END CATCH

---------Tabelas associadas a operações---------
GO
BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE operacional.campoPreenchimento (
      idCampo INT,
      idTipificacao INT NOT NULL,
      nomeCampo VARCHAR(100) NOT NULL,

      CONSTRAINT PK_CampoTipo PRIMARY KEY(idCampo, idTipificacao),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela campoPreenchimento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela campoPreenchimento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE operacional.preenchimento_documento (
      idCampo INT NOT NULL,
      idTipificacao INT NOT NULL,
      idDocumento INT NOT NULL,
      valorInserido VARCHAR(100) NOT NULL,

      CONSTRAINT FK_CampoTipoDoc FOREIGN KEY(idCampo, idTipificacao)
        REFERENCES operacional.campoPreenchimento(idCampo, idTipificacao),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela preenchimento_documento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela preenchimento_documento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE operacional.padraoTratamento (
      idTratamento INT NOT NULL,
      nomeTratamento VARCHAR(100) NOT NULL,

      CONSTRAINT PK_PadraoTratamento PRIMARY KEY(idTratamento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela padraoTratamento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela padraoTratamento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE operacional.tipificacao_tratamento (
      idTipificacao INT NOT NULL,
      idTratamento INT NOT NULL,

      CONSTRAINT FK_TipificacaoTratamento FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao),
      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES operacional.padraoTratamento(idTratamento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela tipificacao_tratamento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela tipificacao_tratamento não criada.'
END CATCH

------------------------------------------------------------------------------------

---------Tabelas associadas a processos---------
GO
BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.regras_encaminhamento (
      idRegra INT NOT NULL,
      conteudoRegra VARCHAR(100) NOT NULL,

      CONSTRAINT PK_Regra PRIMARY KEY(idRegra),
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela regras_encaminhamento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela regras_encaminhamento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.tratamento_encaminhamento (
      idTratamento INT NOT NULL,
      idRegra INT NOT NULL,

      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES operacional.padraoTratamento(idTratamento),
      CONSTRAINT FK_Regra FOREIGN KEY(idRegra) 
        REFERENCES processo.regras_encaminhamento(idRegra)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela tratamento_encaminhamento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela tratamento_encaminhamento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.UO_encaminhamento (
      idUO INT NOT NULL,
      idRegra INT NOT NULL,

      CONSTRAINT FK_UnidadeOrganica FOREIGN KEY(idUO)
        REFERENCES sgd.unidadeOrganica(idUO),
      CONSTRAINT FK_PadraoRegraUO FOREIGN KEY(idRegra)
        REFERENCES processo.regras_encaminhamento(idRegra)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela UO_encaminhamento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela UO_encaminhamento não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.documento_UO (
      idDocumento INT NOT NULL,
      idUO INT NOT NULL,

      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento),
      CONSTRAINT FK_UnidadeOrganicaDoc FOREIGN KEY(idUO)
        REFERENCES sgd.unidadeOrganica(idUO)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela documento_UO.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela documento_UO não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.UO_notificacao (
      idUO INT NOT NULL,
      idNotificacao INT NOT NULL,

      CONSTRAINT FK_UnidadeOrganicaNotificacao FOREIGN KEY(idUO)
        REFERENCES sgd.unidadeOrganica(idUO),
      CONSTRAINT FK_Notificacao FOREIGN KEY(idNotificacao)
        REFERENCES sgd.notificacao(idNotificacao)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela UO_notificacao.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela UO_notificacao não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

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

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela encaminhamento_interveniente.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela encaminhamento_interveniente não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.notificacao_interveniente (
      idNotificacao INT NOT NULL,
      idInterveniente INT NOT NULL,

      CONSTRAINT FK_NotificacaoInterveniente FOREIGN KEY(idNotificacao) 
        REFERENCES sgd.notificacao(idNotificacao),
      CONSTRAINT FK_IntervenienteNotificacao FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela notificacao_interveniente.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela notificacao_interveniente não criada.'
END CATCH

BEGIN TRY
  BEGIN TRANSACTION

    CREATE TABLE processo.interveniente_documento (
      idInterveniente INT NOT NULL,
      idDocumento INT NOT NULL,

      CONSTRAINT FK_IntervenienteDocumento FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente),
      CONSTRAINT FK_DocumentoInterveniente FOREIGN KEY(idDocumento)
        REFERENCES sgd.Documento(idDocumento)
    );

  COMMIT TRANSACTION
  PRINT 'Tudo bem na tabela interveniente_documento.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - Tabela interveniente_documento não criada.'
END CATCH

------------------------------------------------------------------------------------
