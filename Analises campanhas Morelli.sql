CREATE DATABASE campanhas_morelli;
use campanhas_morelli;

/* CRIAÇÃO DE TABELAS: neste projeto em específico a criação das tabelas foi realizada através do ''Table Data Import Wizard''.
A tipagem dos dados das colunas e a colocação de underlines nos nomes foram realizadas através desta mesma ferramenta. */

/*QUERRYS*/

/* VISÃO GERAL DAS TABELAS*/

SELECT * from desempenho_anuncios;
SELECT * FROM engajamento_mensagens;
SELECT * FROM engajamento_video;

/* Qual anúncio teve mais alcance?*/

SELECT nome_anuncio, alcance
FROM desempenho_anuncios
ORDER BY alcance DESC;

/* Qual anúncio teve mais conversas iniciadas com um custo por conversa mais baixo?*/

SELECT nome_anuncio, 
valor_usado,
conversas_mensagens AS total_conversas,
custo_conversa_mensagens AS custo_por_conversa
FROM engajamento_mensagens
ORDER BY custo_por_conversa ASC;

/* Qual anúncio teve mais impressões e cliques no link ao mesmo tempo? (junção da tabela ''desempenho_anuncios'' com a ''engajamento_mensagens''
para cruzamento de informações*/

SELECT d.nome_anuncio,
       d.impressoes,
       d.cliques_link,
       m.conversas_mensagens
       FROM desempenho_anuncios d
       JOIN engajamento_mensagens m
       ON d.nome_anuncio = m.nome_anuncio
       ORDER BY d.impressoes DESC;
       
       /* Qual anúncio teve maior número de expectadores em todos os períodos dos vídeos?*/
       
       SELECT nome_anuncio,
       `reproducoes_25%video` AS `assistiram_25%`,
       `reproducoes_50%video` AS `assistiram_50%`,
       `reproducoes_75%video` AS `assistiram_75%`,
       `reproducoes_95%video` AS `assistiram_95%`,
       `reproducoes_100%video` AS `assistiram_100%`
       FROM engajamento_video
       ORDER BY `assistiram_25%` DESC;
       
       
       
       