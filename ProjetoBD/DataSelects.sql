USE ProjetoBD2026;
GO
------------------------------------------------------------------------------------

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

------------------------------------------------------------------------------------

-- Triggers 3.1 
SELECT * FROM sgd.documento
    WHERE hiden = 0;

SELECT * FROM sgd.documento
    WHERE hiden = 1;