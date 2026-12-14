USE ProjetoBD2026;
GO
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
           (10, 'Informação de Suporte à Gestão'),
           (11, 'Certidão de Nascimento');
  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção dos tipos.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir Tipos de Documentos.'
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
  PRINT 'Tudo bem na inserção dos estados.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir Estados de Documentos.'
END CATCH

------------------------------------------------------------------------------------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.documento (idDocumento, idTipificacao, idEstado, nomeDocumento, descricao)
    VALUES
      (1,  1,  7, 'DOC-01', 'Fatura de fornecimento de material de escritório'),
      (2,  2,  7, 'DOC-02', 'Nota de crédito referente a devolução parcial'),
      (3,  3,  7, 'DOC-03', 'Recibo de pagamento de serviços externos'),
      (11, 1,  7, 'DOC-11', 'Fatura de prestação de serviços informáticos'),

      (4,  4,  4, 'DOC-04', 'Guia de transporte de mercadorias para armazém'),
      (5,  5,  5, 'DOC-05', 'Contrato de trabalho a termo certo'),
      (6,  6,  2, 'DOC-06', 'Nota informativa interna sobre horário de expediente'),
      (7,  7,  1, 'DOC-07', 'Atestado médico de ausência justificada'),
      (8,  8,  5, 'DOC-08', 'Certidão comercial atualizada da empresa'),
      (9,  9,  4, 'DOC-09', 'Cópia de documento de identificação para registo'),
      (10, 10, 2, 'DOC-10', 'Relatório de informação de suporte à gestão mensal'),
      (12, 8,  3, 'DOC-12', 'Certidão fiscal com validação pendente por bloqueio'),
      (13, 11, 3, 'DOC-13', 'Certidão de Nascimento de Michael Scott');

  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção dos documentos.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
  PRINT 'Erro ao inserir documentos.'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de Arquivos Documentais no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.arquivoDocumental
        VALUES
            (1, 1,  'Arquivo Físico Permanente', 'Sala A', 'Estante 01', 'Prateleira A'),
            (2, 3,  'Arquivo Físico Permanente', 'Sala A', 'Estante 02', 'Prateleira C'),
            (3, 6,  'Arquivo Físico Permanente', 'Sala B', 'Armário 04', 'Caixa 12'),
            (4, 7,  'Arquivo Físico Permanente', 'Sala B', 'Estante 01', 'Prateleira B'),
            (5, 10, 'Arquivo Físico Permanente', 'Cave', 'Corredor 03', 'Caixa 07');

  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção dos Arquivos Documentias.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
  PRINT 'Erro ao inserir arquivos.'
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
  PRINT 'Tudo bem na inserção das unidades organicas.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir Unidades Orgãnicas.'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de notificações no SGD---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO sgd.notificacao
    VALUES
      (1, 1, 0,  'Fatura DOC-2026-001 enviada para validação da UO e conhecimento da Tesouraria/Contabilidade.'),
      (2, 4, 0,  'Guia DOC-2026-004 encaminhada para aprovação da UO dentro do prazo definido.'),
      (3, 8, 1,  'Certidão DOC-2026-008 validada; emitida indicação para prosseguimento do processo.'),
      (4, 11, 1, 'Fatura DOC-2026-011 arquivada após conclusão do workflow e registo no arquivo físico.'),
      (5, 12, 0, 'Alerta de falha/escalamento: validação pendente em DOC-2026-012 reencaminhada a superior.');

  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção das Notificações.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
  PRINT 'Erro ao inserir notificações.'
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
  PRINT 'Tudo bem na inserção dos intervenientes.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir intervenientes.'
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
  PRINT 'Tudo bem na inserção dos campos de preenchimentos.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
    PRINT 'Erro ao inserir campos de preenchimentos.'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de preenchimento de documento comforme os campos de preenchimento existentes---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO operacional.preenchimento_documento
    VALUES
      -- Documento 1 (Tipo 1 - Fatura: DOC-01)
      (1, 1, 1,  'FT 2026/001'),
      (2, 1, 1,  '501234567'),
      (3, 1, 1,  '509876543'),
      (4, 1, 1,  '2026-11-05'),
      (5, 1, 1,  '1450.00'),

      -- Documento 11 (Tipo 1 - Fatura: DOC-11)
      (1, 1, 11, 'FT 2026/011'),
      (2, 1, 11, '502345678'),
      (3, 1, 11, '509876543'),
      (4, 1, 11, '2026-11-18'),
      (5, 1, 11, '6800.00'),

      -- Documento 8 (Tipo 8 - Certidão: DOC-08)
      (1, 8, 8,  'CERT-COM-2026-008'),
      (2, 8, 8,  'Certidão Permanente Comercial'),
      (3, 8, 8,  '2027-08-31'),

      -- Documento 12 (Tipo 8 - Certidão: DOC-12)
      (1, 8, 12, 'CERT-FIS-2026-012'),
      (2, 8, 12, 'Certidão de Situação Fiscal Regularizada'),
      (3, 8, 12, '2026-12-20');

  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção do preenchimento dos documentos.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
  PRINT 'Erro ao inserir preenchimento dos documentos.'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de padrões de tratamento---------

------------------------------------------------------------------------------------

---------Inserção de tipificacao tratamento---------

------------------------------------------------------------------------------------

---------Inserção de regras_encaminhamento---------
------------------------------------------------------------------------------------

---------Inserção de tratamento_encaminhamento---------
------------------------------------------------------------------------------------

---------Inserção de UO_encaminhamento---------
------------------------------------------------------------------------------------

---------Inserção de documento_UO---------

GO
BEGIN TRY
  BEGIN TRANSACTION
    INSERT INTO processo.documento_UO
    VALUES
      (1,  2),
      (1,  1),
      (1,  7),

      (2,  2),
      (2,  7),

      (3,  1),
      (3,  2),

      (4,  8),
      (4,  10),

      (5,  3),
      (5,  6),

      (6,  10),
      (6,  5),

      (7,  3),

      (8,  4),
      (8,  6),

      (9,  3),
      (9,  4),

      (10, 4),
      (10, 9),

      (11, 2),
      (11, 1),
      (11, 4),

      (12, 2),
      (12, 9);

  COMMIT TRANSACTION
  PRINT 'Tudo bem na inserção de documento_UO.'
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION
  PRINT 'Erro ao inserir em documento_UO.'
END CATCH

------------------------------------------------------------------------------------

---------Inserção de UO_notificacao---------
------------------------------------------------------------------------------------

---------Inserção de encaminhamento_interveniente---------
------------------------------------------------------------------------------------

---------Inserção de notificacao_interveniente---------
------------------------------------------------------------------------------------

---------Inserção de interveniente_documento---------

--3.1 - Obtenha/Liste todos os documentos de uma UO e com os respectivos estados.
SELECT su.nomeUO, sd.nomeDocumento, se.nomeEstado 
    FROM sgd.unidadeOrganica su
    INNER JOIN processo.documento_UO pdu ON pdu.idUO = su.idUO
    LEFT JOIN sgd.documento sd ON sd.idDocumento = pdu.idDocumento
    INNER JOIN sgd.estado se ON se.idEstado = sd.idEstado
    ORDER BY su.idUO;

--3.2 - Obtenha/Liste todos os documentos num determinado estado e respetiva UO.
GO
CREATE FUNCTION listaDocsPorEstado(@nomeEstado VARCHAR(100))
RETURNS TABLE
AS
RETURN (
    SELECT sd.nomeDocumento, se.nomeEstado, su.nomeUO
      FROM sgd.Documento sd
      INNER JOIN sgd.estado se ON sd.idEstado = se.idEstado
      INNER JOIN processo.documento_UO pdu ON sd.idDocumento = pdu.idDocumento
      INNER JOIN sgd.unidadeOrganica su ON pdu.idUO = su.idUO
      WHERE se.nomeEstado = @nomeEstado
);

GO
SELECT * FROM listaDocsPorEstado('Arquivado')

--3.3 - Obtenha/Liste o “workflow” completo de um qualquer documento.
GO
SELECT sd.idDocumento, sd.nomeDocumento, se.nomeEstado
    FROM sgd.documento sd
    LEFT JOIN sgd.estado se ON se.idEstado = sd.idEstado
    ORDER BY sd.idDocumento;

--3.4 - Obtenha/Liste todos os documentos entrados num determinado dia.
GO
CREATE FUNCTION listaDocsPorDia(@diaEntrada INT)
RETURNS TABLE
AS
RETURN (
    SELECT nomeDocumento
    FROM sgd.documento
    WHERE DAY(dataInsercao) = @diaEntrada 
);

GO
SELECT * FROM listaDocsPorDia(06)

--3.5 - Obtenha/Liste todos os documentos entrados num determinado dia com o seu estado atual e a sua UO.
GO
CREATE FUNCTION listaDocsPorDiaComEstadoEUO(@diaEntrada INT)
RETURNS TABLE
AS
RETURN (
  SELECT sd.nomeDocumento, se.nomeEstado, su.nomeUO
  FROM sgd.documento sd
  INNER JOIN sgd.estado se ON se.idEstado = sd.idEstado
  LEFT JOIN processo.documento_UO pd ON pd.idDocumento = sd.idDocumento
  INNER JOIN sgd.unidadeOrganica su ON su.idUO = pd.idUO
  WHERE DAY(sd.dataInsercao) = @diaEntrada
);

GO
SELECT * FROM listaDocsPorDiaComEstadoEUO(06)

--3.6 - Obtenha/Liste todas as notificações associadas a um documento.
GO
SELECT sd.nomeDocumento, sn.conteudoNotificacao
    FROM sgd.documento sd 
    LEFT JOIN sgd.notificacao sn ON sn.idDocumento = sd.idDocumento
    ORDER BY sd.idDocumento;

-- 3.7 - Obtenha/Liste todas as notificações associada a uma acção (mudança de estado).

GO 
SELECT sn.conteudoNotificacao FROM sgd.notificacao sn
  WHERE sn.mudancaDeEstado = 1;