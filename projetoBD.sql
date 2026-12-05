CREATE DATABASE ProjetoBD2026;
GO


USE ProjetoBD2026;


GO
CREATE SCHEMA sgd;

GO
CREATE SCHEMA processo;

GO
CREATE SCHEMA operacional;

GO
BEGIN TRY
  BEGIN TRANSACTION

---------Tabelas associadas ao SGD---------

    CREATE TABLE sgd.documento (
      idDocumento INT NOT NULL,
      idTipificacao INT NULL,
      nomeDocumento VARCHAR(100) NOT NULL,
      estado VARCHAR(100) NOT NULL,
      CONSTRAINT PK_Documento PRIMARY KEY(idDocumento)
    );

    CREATE TABLE sgd.tipificacao (
      idTipificacao INT NOT NULL,
      nomeTificacao VARCHAR(100) NOT NULL,
      CONSTRAINT PK_Tipificacao PRIMARY KEY(idTipificacao)
    );

    CREATE TABLE sgd.interveniente (
      idInterveniente INT NOT NULL,
      nomeInterveniente VARCHAR(100) NOT NULL,
      cargo VARCHAR(100) NOT NULL,
      CONSTRAINT PK_Interveniente PRIMARY KEY(idInterveniente)
    );

    CREATE TABLE sgd.notificacao (
      idNotificacao INT NOT NULL,
      conteudoNotificacao VARCHAR(100) NOT NULL,
      CONSTRAINT PK_Notificacao PRIMARY KEY(idNotificacao)
    );

    CREATE TABLE sgd.unidade_organica (
      idUO INT NOT NULL,
      nomeUO VARCHAR(100) NOT NULL,
      CONSTRAINT PK_UnidadeOrganica PRIMARY KEY(idUO)
    );

    CREATE TABLE sgd.arquivo_documental (
      idArquivo INT NOT NULL,
      idDocumento INT NOT NULL,
      CONSTRAINT PK_Arquivo PRIMARY KEY(idArquivo),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

    CREATE TABLE sgd.padrao_tratamento (
      idTratamento INT NOT NULL,
      idTipificacao INT NOT NULL,
      nomeTratamento VARCHAR(100) NOT NULL,
      CONSTRAINT PK_PadraoTratamento PRIMARY KEY(idTratamento),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao)
    );

---------Tabelas associadas a processos---------

    
    CREATE TABLE processo.regras_encaminhamento (
      idRegra INT NOT NULL,
      idInterveniente INT NOT NULL,
      conteudoRegra VARCHAR(100) NOT NULL,
      CONSTRAINT PK_Regra PRIMARY KEY(idRegra),
      CONSTRAINT FK_Interveniente FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente)
    );

    CREATE TABLE processo.tarefas_interveniente (
      idTarefa INT NOT NULL,
      idRegra INT NOT NULL,
      idDocumento INT NOT NULL,
      CONSTRAINT PK_TarefaInterveniente PRIMARY KEY(idTarefa),
      CONSTRAINT FK_Regra FOREIGN KEY(idRegra)
        REFERENCES processo.regras_encaminhamento(idRegra),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento) 
        REFERENCES sgd.documento(idDocumento)
    );

    CREATE TABLE processo.tipificacao_tratamento (
      idTipificacao INT NOT NULL,
      idTratamento INT NOT NULL,
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao),
      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES sgd.padrao_tratamento(idTratamento)
    );

    CREATE TABLE processo.tratamento_encaminhamento (
      idTratamento INT NOT NULL,
      idRegra INT NOT NULL,
      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES sgd.padrao_tratamento(idTratamento),
      CONSTRAINT FK_Regra FOREIGN KEY(idRegra) 
        REFERENCES processo.regras_encaminhamento(idRegra)
    );

    CREATE TABLE processo.encaminhamento_interveniente (
      idRegra INT NOT NULL,
      idInterveniente INT NOT NULL,
      valorPadrao INT NULL,
      tipoResponsabilidade VARCHAR(100) NOT NULL,
      dataLimite DATE NULL,
      CONSTRAINT FK_Regra FOREIGN KEY(idRegra) 
        REFERENCES processo.regras_encaminhamento(idRegra),
      CONSTRAINT FK_Interveniente FOREIGN KEY(idInterveniente)
        REFERENCES sgd.interveniente(idInterveniente)
    );

    CREATE TABLE processo.UO_encaminhamento (
      idUO INT NOT NULL,
      idTratamento INT NOT NULL,
      CONSTRAINT FK_UnidadeOrganica FOREIGN KEY(idUO)
        REFERENCES sgd.unidade_organica(idUO),
      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES sgd.padrao_tratamento(idTratamento)
    );

    CREATE TABLE processo.UO_notificacao (
      idUO INT NOT NULL,
      idNotificacao INT NOT NULL,
      CONSTRAINT FK_UnidadeOrganica FOREIGN KEY(idUO)
        REFERENCES sgd.unidade_organica(idUO),
      CONSTRAINT FK_Notificacao FOREIGN KEY(idNotificacao)
        REFERENCES sgd.notificacao(idNotificacao)
    );

    CREATE TABLE processo.documento_UO (
      idDocumento INT NOT NULL,
      idUO INT NOT NULL,
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento),
      CONSTRAINT FK_UnidadeOrganica FOREIGN KEY(idUO)
        REFERENCES sgd.unidade_organica(idUO)
    );

---------Tabelas associadas a operações---------

    CREATE TABLE operacional.execucao_tratamento (
      idExecucao INT NOT NULL,
      idDocumento INT NOT NULL,
      idTratamento INT NOT NULL,
      CONSTRAINT PK_ExecucaoTratamento PRIMARY KEY(idExecucao),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento),
      CONSTRAINT FK_PadraoTratamento FOREIGN KEY(idTratamento)
        REFERENCES sgd.padrao_tratamento(idTratamento)
    );

    CREATE TABLE operacional.campo_preenchimento (
      idCampo INT NOT NULL,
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
        REFERENCES operacional.campo_preenchimento(idCampo),
      CONSTRAINT FK_Documento FOREIGN KEY(idDocumento)
        REFERENCES sgd.documento(idDocumento)
    );

  COMMIT TRANSACTION
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro - PENSAR MELHOR AQUI'
END CATCH