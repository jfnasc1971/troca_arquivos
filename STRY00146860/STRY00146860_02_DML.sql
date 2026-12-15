begin;

--
-- STRY00146860 - SIGCT - Defeito nos indicadores do contrato 4012/2025 e 3034/2023
--

-- INICIO
 

-- CONTRATO 03034/2023 - FOTON  (nu_contrato = 849) 

 
 -- Contrato 03034/2023 (nu_contrato = 849) — Grupo 64 (Equipes de Grupo 03)
-- Habilita a aplicação do indicador IEQDEP (21) em gcttb115_grupo_indicador
-- (faixas de FNS já configuradas em gcttb131_tipo_faixa_indicador)
 
 UPDATE gct.gcttb115_grupo_indicador
   SET ic_aplica_indicador = 'S'
 WHERE nu_contrato = 849
   AND nu_tipo_grupo = 64
   AND nu_tipo_indicador = 21;

-- Contrato 03034/2023 (nu_contrato = 849) — Indicador 19 (IEQQET - Estoque do Serviço)
-- Base: 22 situações de serviço contratado (gcttb192_servico_contratado)

-- Limpeza prévia dos registros do contrato 03034/2023 (indicador 19 - IEQQET)
DELETE FROM gct.gcttb192_servico_contratado
 WHERE nu_contrato = 849
   AND nu_tipo_indicador = 19
   AND nu_tipo_grupo IN (63, 64, 65, 87, 97);


-- Grupo 63: Equipes de Grupo 02
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,849,19,536); -- Não Aceito

-- Grupo 64: Equipes de Grupo 03
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,849,19,536); -- Não Aceito

-- Grupo 65: Equipes de Grupo 04
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,849,19,536); -- Não Aceito

-- Grupo 87: Equipes de Grupo 04-A Dados
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (87,849,19,536); -- Não Aceito

-- Grupo 97: Equipes de Grupo 04-B UX
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (97,849,19,536); -- Não Aceito

-- select e.co_equipe,
--        gct.gctfn905_executar_ajuste_equipe(
--            e.co_equipe,
--            'STRY00146860',
--            1
--        ) as nu_ajuste
--   from gct.gcttb087_equipe e
--  where e.nu_contrato = 849 -- 03034/2023 - FOTON
--    and e.nu_tipo_grupo = 63 -- Equipes de Grupo 04
--    and e.nu_situacao_equipe in (1,2) -- 1: Ativa; 2: Concluída
--    and coalesce(e.ic_permite_ajuste,'S') = 'S'
--  order by e.co_equipe;
 
--  select e.co_equipe,
--        gct.gctfn905_executar_ajuste_equipe(
--            e.co_equipe,
--            'STRY00146860',
--            1
--        ) as nu_ajuste
--   from gct.gcttb087_equipe e
--  where e.nu_contrato = 849 -- 03034/2023 - FOTON
--    and e.nu_tipo_grupo = 64 -- Equipes de Grupo 04
--    and e.nu_situacao_equipe in (1,2) -- 1: Ativa; 2: Concluída
--    and coalesce(e.ic_permite_ajuste,'S') = 'S'
--  order by e.co_equipe;
 
--  select e.co_equipe,
--        gct.gctfn905_executar_ajuste_equipe(
--            e.co_equipe,
--            'STRY00146860',
--            1
--        ) as nu_ajuste
--   from gct.gcttb087_equipe e
--  where e.nu_contrato = 849 -- 03034/2023 - FOTON
--    and e.nu_tipo_grupo = 65 -- Equipes de Grupo 04
--    and e.nu_situacao_equipe in (1,2) -- 1: Ativa; 2: Concluída
--    and coalesce(e.ic_permite_ajuste,'S') = 'S'
--  order by e.co_equipe;
 
 
-- select e.co_equipe,
--        gct.gctfn905_executar_ajuste_equipe(
--            e.co_equipe,
--            'STRY00146860',
--            1
--        ) as nu_ajuste
--   from gct.gcttb087_equipe e
--  where e.nu_contrato = 849 -- 03034/2023 - FOTON
--    and e.nu_tipo_grupo = 87 -- Equipes de Grupo 04
--    and e.nu_situacao_equipe in (1,2) -- 1: Ativa; 2: Concluída
--    and coalesce(e.ic_permite_ajuste,'S') = 'S'
--  order by e.co_equipe;
 
-- select e.co_equipe,
--        gct.gctfn905_executar_ajuste_equipe(
--            e.co_equipe,
--            'STRY00146860',
--            1
--        ) as nu_ajuste
--   from gct.gcttb087_equipe e
--  where e.nu_contrato = 849 -- 03034/2023 - FOTON
--    and e.nu_tipo_grupo = 97 -- Equipes de Grupo 04
--    and e.nu_situacao_equipe in (1,2) -- 1: Ativa; 2: Concluída
--    and coalesce(e.ic_permite_ajuste,'S') = 'S'
--  order by e.co_equipe;
 
-- FIM
insert into gct.gcttb900_hstco_objetos_bd(no_objeto)
values ('STRY00146860_02_DML.sql');

commit;
