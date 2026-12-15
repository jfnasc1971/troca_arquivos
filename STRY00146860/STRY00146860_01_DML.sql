begin;

--
-- STRY00146860 - SIGCT - Defeito nos indicadores do contrato 4012/2025 e 3034/2023
--

-- INICIO

-- CONTRATO 04012/2025 - SPREAD  (nu_contrato = 1004) 

update gct.gcttb055_servico_contrato
   set ic_servico_compoe_calculo_fns = 'S' -- Sim: compõe cálculo do indicador
 where nu_contrato = 1004 -- 04012/2025 - SPREAD
   and nu_tipo_grupo = 65 -- Equipes de Grupo 04
   and nu_tipo_servico in (
       958,  -- Serviço de Análise de Negócio
       959,  -- Serviço de Configuração de Mudança
       960,  -- Apoio a Arquitetura de Software
       1795, -- Serviço de Análise de Banco de Dados
       1806, -- Serviço de Manutenção de Ambiente
       1815, -- Serviço de Coach Ágil
       1825, -- Serviço de Apoio ao Planejamento
       1826, -- Serviço de Apoio à Experiência do Usuário
       1835, -- Apoio à Gestão de Projetos
       1836  -- Serviço de Apoio à Segurança
   );


-- Contrato 04012/2025 (nu_contrato = 1004) — Grupo 147 (Grupo 04-A)
-- Habilita a aplicação do indicador IEQDEP (21) em gcttb115_grupo_indicador
-- (faixas de FNS já configuradas em gcttb131_tipo_faixa_indicador)

UPDATE gct.gcttb115_grupo_indicador
   SET ic_aplica_indicador = 'S'
 WHERE nu_contrato = 1004
   AND nu_tipo_grupo = 147
   AND nu_tipo_indicador = 21;
   
-- Limpeza prévia dos registros do contrato 04012/2025 (indicador 19 - IEQQET)
DELETE FROM gct.gcttb192_servico_contratado
 WHERE nu_contrato = 1004
   AND nu_tipo_indicador = 19
   AND nu_tipo_grupo IN (63, 64, 65, 147);

-- Grupo 63: Equipes de Grupo 02
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (63,1004,19,536); -- Não Aceito

-- Grupo 64: Equipes de Grupo 03
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (64,1004,19,536); -- Não Aceito

-- Grupo 65: Equipes de Grupo 04
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (65,1004,19,536); -- Não Aceito

-- Grupo 147: Equipes de Grupo 04-A
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,594); -- Trabalho em andamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,533); -- Preparado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,1);   -- Em Atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,135); -- Validado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,490); -- Recebido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,491); -- Registrado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,568); -- Em atendimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,573); -- Concluido
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,493); -- Rejeitado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,112); -- Entregue
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,129); -- Acionado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,105); -- Concluído
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,596); -- Testando
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,475); -- Implantado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,539); -- Em Refinamento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,2);   -- Concluída
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,433); -- Aceito
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,476); -- Implementado
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,103); -- Em Desenvolvimento
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,487); -- Pronto
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,595); -- Pronto para testes
INSERT INTO gct.gcttb192_servico_contratado (nu_tipo_grupo,nu_contrato,nu_tipo_indicador,nu_situacao_atendimento) VALUES (147,1004,19,536); -- Não Aceito


-- select e.co_equipe,
--        gct.gctfn905_executar_ajuste_equipe(
--            e.co_equipe,
--            'STRY00146860',
--            1
--        ) as nu_ajuste
--   from gct.gcttb087_equipe e
--  where e.nu_contrato = 1004  
--    and e.nu_tipo_grupo = 63 -- Equipes de Grupo 04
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
--  where e.nu_contrato = 1004  
--    and e.nu_tipo_grupo = 64 -- Equipes de Grupo 04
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
--  where e.nu_contrato = 1004  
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
--  where e.nu_contrato = 1004  
--    and e.nu_tipo_grupo = 147 --  Grupo 04-A
--    and e.nu_situacao_equipe in (1,2) -- 1: Ativa; 2: Concluída
--    and coalesce(e.ic_permite_ajuste,'S') = 'S'
--  order by e.co_equipe;
 
 
-- FIM
insert into gct.gcttb900_hstco_objetos_bd(no_objeto)
values ('STRY00146860_01_DML.sql');

commit;
