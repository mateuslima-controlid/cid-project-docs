---
title: "Rastreabilidade e Testes — Indoor Video Station"
doc-id: "IVS-F001"
doc-version: "01"
date: "30/07/2026"
author:
  - "Mateus Mangueira"
status: "Em Execução"
product: "Indoor Video Station (IVS)"
area: "Engenharia de Produto"
papersize: a3paper
fontsize: 9pt
geometry: "a3paper, landscape, top=15mm, bottom=15mm, left=18mm, right=18mm, headheight=18mm"
---

# Histórico de Revisões

| Versão | Data       | Autor            | Descrição                                                  |
|--------|------------|------------------|--------------------------------------------------------------|
| 01     | 30/07/2026 | Mateus Mangueira | Versão inicial — RTM populada com requisitos do D002 v01.  |

---

# RTM — Matriz de Rastreabilidade

> Casos de teste (TC) serão adicionados após definição da arquitetura (IVS-D003).
> Colunas ID Módulo, Resultado Esperado e Evidência serão incorporadas no Log de Testes quando os TCs forem criados.

| ID Req.   | Grupo                    | Descrição do Requisito                                                                | TC  | Método de Verificação | Status   |
|-----------|--------------------------|--------------------------------------------------------------------------------------|-----|-----------------------|----------|
| REQ-1.1.1 | Conectividade            | O sistema DEVE suportar conexão de rede via Ethernet.                                | —   | Teste funcional       | Pendente |
| REQ-1.1.2 | Conectividade            | O sistema DEVE suportar conexão de rede via Wi-Fi (2.4 GHz e 5 GHz).                | —   | Teste funcional       | Pendente |
| REQ-1.1.3 | Conectividade            | O sistema DEVE operar com apenas uma interface ativa (Ethernet ou Wi-Fi).            | —   | Teste funcional       | Pendente |
| REQ-1.1.4 | Conectividade            | O sistema DEVE exibir status da conexão de rede ativa na interface.                  | —   | Inspeção visual       | Pendente |
| REQ-1.2.1 | Chamadas                 | O sistema DEVE permitir iniciar chamada de vídeo e áudio para dispositivo registrado. | —  | Teste funcional       | Pendente |
| REQ-1.2.2 | Chamadas                 | O sistema DEVE permitir receber e atender chamadas de dispositivos registrados.       | —   | Teste funcional       | Pendente |
| REQ-1.2.3 | Chamadas                 | O sistema DEVE permitir encerrar uma chamada em andamento.                            | —   | Teste funcional       | Pendente |
| REQ-1.2.4 | Chamadas                 | O sistema DEVE permitir acessar a câmera de dispositivo sem chamada (modo monitor).  | —   | Teste funcional       | Pendente |
| REQ-1.2.5 | Chamadas                 | O sistema DEVE permitir acionar áudio de dispositivo sem chamada (intercomunicação). | —   | Teste funcional       | Pendente |
| REQ-1.2.6 | Chamadas                 | O sistema DEVE exibir notificação visual e sonora para chamadas recebidas.            | —   | Inspeção visual       | Pendente |
| REQ-1.3.1 | Ger. Dispositivos        | O sistema DEVE permitir cadastrar dispositivos compatíveis.                           | —   | Teste funcional       | Pendente |
| REQ-1.3.2 | Ger. Dispositivos        | O sistema DEVE permitir remover dispositivos cadastrados.                             | —   | Teste funcional       | Pendente |
| REQ-1.3.3 | Ger. Dispositivos        | O sistema DEVE exibir status de cada dispositivo (online, offline, ocupado).          | —   | Teste funcional       | Pendente |
| REQ-1.3.4 | Ger. Dispositivos        | O sistema DEVE permitir nomear e configurar individualmente cada dispositivo.         | —   | Teste funcional       | Pendente |
| REQ-1.3.5 | Ger. Dispositivos        | O sistema DEVE suportar múltiplos dispositivos cadastrados e ativos simultaneamente.  | —   | Teste funcional       | Pendente |
| REQ-1.4.1 | Controle de Acesso       | O sistema DEVE integrar com o MAE ControlID via rede local.                           | —   | Teste de integração   | Pendente |
| REQ-1.4.2 | Controle de Acesso       | O sistema DEVE permitir acionar portas conectadas ao MAE.                             | —   | Teste funcional       | Pendente |
| REQ-1.4.3 | Controle de Acesso       | O sistema DEVE ler estado de sensores conectados ao MAE.                              | —   | Teste funcional       | Pendente |
| REQ-1.4.4 | Controle de Acesso       | O sistema DEVE ler estado de botões conectados ao MAE.                                | —   | Teste funcional       | Pendente |
| REQ-1.4.5 | Controle de Acesso       | O sistema DEVE suportar Wiegand (entrada e saída) via MAE.                            | —   | Teste funcional       | Pendente |
| REQ-1.5.1 | Gravação e Captura       | O sistema DEVE permitir gravar áudio e vídeo de chamadas.                             | —   | Teste funcional       | Pendente |
| REQ-1.5.2 | Gravação e Captura       | O sistema DEVE permitir capturar imagens estáticas da câmera de dispositivo.          | —   | Teste funcional       | Pendente |
| REQ-1.5.3 | Gravação e Captura       | O sistema DEVE armazenar gravações e capturas em armazenamento local.                 | —   | Inspeção de arquivos  | Pendente |
| REQ-1.5.4 | Gravação e Captura       | O sistema DEVE permitir exportar gravações e capturas via pendrive USB.               | —   | Teste funcional       | Pendente |
| REQ-1.6.1 | Histórico de Eventos     | O sistema DEVE registrar eventos de chamadas com data, hora e dispositivo.            | —   | Inspeção de log       | Pendente |
| REQ-1.6.2 | Histórico de Eventos     | O sistema DEVE registrar eventos de acionamento de acesso com data, hora e origem.    | —   | Inspeção de log       | Pendente |
| REQ-1.6.3 | Histórico de Eventos     | O sistema DEVE permitir exportar histórico de eventos via pendrive USB.               | —   | Teste funcional       | Pendente |
| REQ-1.7.1 | Ger. Usuários            | O sistema DEVE permitir cadastrar usuários com nome.                                  | —   | Teste funcional       | Pendente |
| REQ-1.7.2 | Ger. Usuários            | O sistema DEVE permitir remover usuários cadastrados.                                 | —   | Teste funcional       | Pendente |
| REQ-1.7.3 | Ger. Usuários            | O sistema DEVE permitir editar dados de usuário cadastrado.                           | —   | Teste funcional       | Pendente |
| REQ-1.7.4 | Ger. Usuários            | O sistema DEVE permitir exportar base de usuários via pendrive USB.                   | —   | Teste funcional       | Pendente |
| REQ-1.7.5 | Ger. Usuários            | O sistema DEVE permitir importar base de usuários via pendrive USB.                   | —   | Teste funcional       | Pendente |
| REQ-1.8.1 | Interface e Sistema      | O sistema DEVE operar em tela touchscreen de 7" como interface principal.             | —   | Inspeção visual       | Pendente |
| REQ-1.8.2 | Interface e Sistema      | O sistema DEVE exibir tela de descanso configurável com suporte a vídeo.              | —   | Teste funcional       | Pendente |
| REQ-1.8.3 | Interface e Sistema      | O sistema DEVE fornecer interface de configuração (rede, dispositivos, usuários).     | —   | Teste funcional       | Pendente |
| REQ-1.8.4 | Interface e Sistema      | O sistema PODE suportar múltiplos idiomas, com PT-BR como padrão.                     | —   | Inspeção visual       | Pendente |
| RNF-001   | Desempenho               | Chamada DEVE ser estabelecida em ≤ 3 s após comando em rede local.                   | —   | Teste de desempenho   | Pendente |
| RNF-002   | Disponibilidade          | Sistema DEVE operar por ≥ 30 dias sem reinicialização não planejada.                  | —   | Validação em campo    | Pendente |
| RNF-003   | Segurança                | Comunicação IVS ↔ MAE DEVE ser autenticada.                                           | —   | Teste de integração   | Pendente |
| RNF-004   | Armazenamento            | Sistema DEVE manter histórico de ≥ 30 dias sem necessidade de limpeza manual.         | —   | Teste de capacidade   | Pendente |

---

# Log de Testes

> Casos de teste serão criados após definição da arquitetura (IVS-D003) e início da implementação.

---

# Anomalias

> Nenhuma anomalia registrada até o momento.

---

# Resumo

## Requisitos

| Métrica             | Valor |
|---------------------|-------|
| Total de requisitos | 40    |
| Pass                | 0     |
| Fail                | 0     |
| Pendente            | 40    |
| Cobertura (%)       | 0%    |

## Testes

| Métrica             | Valor |
|---------------------|-------|
| Total de testes     | 0     |
| Pass                | 0     |
| Fail                | 0     |
| Pendente            | 0     |
| Taxa de sucesso (%) | —     |

## Anomalias

| Métrica             | Valor |
|---------------------|-------|
| Total de anomalias  | 0     |
| Abertas             | 0     |
| Em Análise          | 0     |
| Resolvidas          | 0     |
| Alta severidade     | 0     |

## Status Geral do Projeto

| Critério de Encerramento                          | Status                               |
|-----------------------------------------------------|----------------------------------------|
| Todos os requisitos com Pass ou N/A               | Pendente — arquitetura não definida  |
| Sem anomalias abertas de severidade Alta          | OK (nenhuma anomalia registrada)     |
| D004 (relatório de encerramento) aprovado         | Pendente                             |
