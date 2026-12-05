/*
CREATE DATABASE ProjetoBD2026;
GO
*/
USE ProjetoBD2026;

------------------------------------------------------------------------------------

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

    CREATE TABLE sgd.estado (
      idEstado INT,
      nomeEstado VARCHAR(100) NOT NULL UNIQUE,

      CONSTRAINT PK_Estado PRIMARY KEY(idEstado)
    );

    CREATE TABLE sgd.documento (
      idDocumento INT,
      idTipificacao INT NULL,
      idEstado INT NOT NULL,
      nomeDocumento VARCHAR(100) NOT NULL UNIQUE,
      descricao VARCHAR(100) NOT NULL,
      dataCriacao DATE NOT NULL DEFAULT '01-01-2020',
      dataInsercao DATETIME NOT NULL DEFAULT GETDATE(),

      CONSTRAINT PK_Documento PRIMARY KEY(idDocumento),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao) 
        REFERENCES sgd.tipificacao(idTipificacao),
      CONSTRAINT FK_EstadoDocumento FOREIGN KEY(idEstado) 
        REFERENCES sgd.estado(idEstado),
      CONSTRAINT CHEK_descricao CHECK(descricao <> ''),
      CONSTRAINT CHEK_dataCriacao CHECK(dataCriacao = '01-01-2020')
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
      nomeUO VARCHAR(100) NOT NULL UNIQUE,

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

      CONSTRAINT PK_CampoTipo PRIMARY KEY(idCampo, idTipificacao),
      CONSTRAINT FK_Tipificacao FOREIGN KEY(idTipificacao)
        REFERENCES sgd.tipificacao(idTipificacao)
    );
    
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

------------------------------------------------------------------------------------

---------Inserção de Tipos de Documentos no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.tipificacao
    VALUES (1, 'Fatura'),
           (2, 'Nota de Débito / Crédito'),
           (3, 'Comprovativo de Pagamento / Recibo'),
           (4, 'Guia de Transporte / Remessa'),
           (5, 'Contrato de Trabalho'),
           (6, 'Nota Informativa'),
           (7, 'Atestado Médico'),
           (8, 'Certidão'),
           (9, 'Documento de Identificação'),
           (10, 'Informação de Suporte à Gestão');
  COMMIT TRANSACTION
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir Tipos de Documentos'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de Estados de Documentos no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.estado
    VALUES (1, 'Rascunho'),
           (2, 'Revisão'),
           (3, 'Bloqueado'),
           (4, 'Pendente de Aprovação'),
           (5, 'Aprovado'),
           (6, 'Substituído'),
           (7, 'Arquivado'),
           (8, 'Eliminado')
  COMMIT TRANSACTION
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir Estados de Documentos'
END CATCH

------------------------------------------------------------------------------------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.documento (idDocumento, idTipificacao, idEstado, nomeDocumento, descricao)
    VALUES
      (1,  1,  7, 'DOC-2026-001', 'Fatura de fornecimento de material de escritório'),
      (2,  2,  7, 'DOC-2026-002', 'Nota de crédito referente a devolução parcial'),
      (3,  3,  7, 'DOC-2026-003', 'Recibo de pagamento de serviços externos'),
      (11, 1,  7, 'DOC-2026-011', 'Fatura de prestação de serviços informáticos'),

      (4,  4,  4, 'DOC-2026-004', 'Guia de transporte de mercadorias para armazém'),
      (5,  5,  5, 'DOC-2026-005', 'Contrato de trabalho a termo certo'),
      (6,  6,  2, 'DOC-2026-006', 'Nota informativa interna sobre horário de expediente'),
      (7,  7,  1, 'DOC-2026-007', 'Atestado médico de ausência justificada'),
      (8,  8,  5, 'DOC-2026-008', 'Certidão comercial atualizada da empresa'),
      (9,  9,  4, 'DOC-2026-009', 'Cópia de documento de identificação para registo'),
      (10, 10, 2, 'DOC-2026-010', 'Relatório de informação de suporte à gestão mensal'),
      (12, 8,  3, 'DOC-2026-012', 'Certidão fiscal com validação pendente por bloqueio');

  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção dos 12 documentos.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
  PRINT 'Erro ao inserir documentos.'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de Unidades Orgânicas no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.unidadeOrganica
    VALUES (1, 'Tesouraria'),
           (2, 'Contabilidade'),
           (3, 'Recursos Humanos'),
           (4, 'Administração'),
           (5, 'Relações Públicas'),
           (6, 'Gabinete Jurídico'),
           (7, 'Aprovisionamento e Compras'),
           (8, 'Património e Inventário'),
           (9, 'Auditoria Interna'),
           (10, 'Expediente Geral')
  COMMIT TRANSACTION
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir Unidade Orgãnica'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de Intervenientes no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.interveniente
    VALUES (1, NULL, 'Michael Scott', 'Diretor Geral'),
           (2, 1, 'Pam Beesly', 'Técnica de Administração'),
           (3, 1, 'Erin Hannon', 'Secretária'),
           (4, 1, 'Andy Bernard', 'Técnico de Relações Públicas'),
           (5, 1, 'Dwight Schrute', 'Auditor Interno'),
           (6, 1, 'Jim Halpert', 'Técnico de Património'),
           (7, 1, 'Stanley Hudson', 'Técnico de Tesouraria'),
           (8, 1, 'Phyllis Vance', 'Técnica de Inventário'),
           (9, 1, 'Angela Martin', 'Chefe de Contabilidade'),
           (10, 9, 'Kevin Malone', 'Contabilista'),
           (11, 9, 'Oscar Martinez', 'Contabilista'),
           (12, 1, 'Toby Flenderson', 'Técnico de Recursos Humanos'),
           (13, 1, 'Kelly Kapoor', 'Assistente de Expediente Geral'),
           (14, 1, 'Ryan Howard', 'Técnico Jurídico'),
           (15, 1, 'Meredith Palmer', 'Técnica de Aprovisionamento')
  COMMIT TRANSACTION
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir intervenientes'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de Campos conforme o tipo de Documento no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    -------Criação de Campos associados so Documento do tipo FATURA-------
    INSERT INTO operacional.campoPreenchimento
    VALUES (1, 1, 'Número de Documento'),
           (2, 1, 'NIPC Vendedor'),
           (3, 1, 'NIF/NIPC Comprador'),
           (4, 1, 'Data da Fatura'),
           (5, 1, 'Valor Total da Fatura')

    -------Criação de Campos associados so Documento do tipo Certidão-------
    INSERT INTO operacional.campoPreenchimento
    VALUES (1, 8, 'Número de Documento'),
           (2, 8, 'Nome da Certidão'),
           (3, 8, 'Data de Expiração')
  COMMIT TRANSACTION
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir campos associados a um tipo de documento'
END CATCH

------------------------------------------------------------------------------------
