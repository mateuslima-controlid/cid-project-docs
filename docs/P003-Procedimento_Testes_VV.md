---
title: "Procedimento de Testes, Verificação e Validação"
doc-id: "P003"
doc-version: "01"
date: "24/06/2026"
author:
  - "[TODO: Nome do Autor]"
reviewed-by: "[TODO: Nome do Revisor]"
approved-by: "[TODO: Nome do Aprovador]"
status: "Rascunho"
area: "Engenharia de Firmware"
---

# Histórico de Revisões

| Versão | Data       | Autor     | Descrição da Alteração |
|--------|------------|-----------|------------------------|
| 01     | 24/06/2026 | [TODO]    | Versão inicial.        |

# Objetivo

Este procedimento define os tipos de teste, as etapas do processo e as responsabilidades de Verificação e Validação (V&V) aplicados ao desenvolvimento de software na Control iD. Ele garante que os produtos atendam aos requisitos especificados e às necessidades dos usuários antes da integração e release.

O procedimento se articula diretamente com o D001/D002 (requisitos), o F001 (rastreabilidade e log de testes) e o P004 (critérios de integração e release).

# Escopo

Aplica-se a todos os projetos de software da Engenharia de Produto que possuam requisitos formalizados em D001 ou D002. Os tipos de teste aplicáveis a cada projeto são determinados pelo responsável técnico com base na complexidade e criticidade do projeto.

# Referências

| Documento | Título                                     | Relação                                                          |
|-----------|--------------------------------------------|------------------------------------------------------------------|
| P001      | Procedimento de Controle de Projeto        | Procedimento raiz — fluxo geral do projeto                       |
| P002      | Plano de Desenvolvimento de Software       | Define o fluxo de desenvolvimento que antecede os testes         |
| P004      | Procedimento de Integração e Release       | Recebe os resultados de V&V como critério de entrada             |
| D001      | Especificações de Projeto                  | Fonte das especificações a serem verificados (projetos menores)  |
| D002      | Especificação de Requisitos                | Fonte dos requisitos a serem verificados (projetos maiores)      |
| F001      | Template de Rastreabilidade e Testes       | Registro de casos de teste, execução e anomalias                 |

# Definições

| Termo                    | Definição                                                                                                    |
|--------------------------|--------------------------------------------------------------------------------------------------------------|
| **Verificação**          | Confirma que o produto foi construído corretamente: *"Estamos construindo o produto do jeito certo?"*       |
| **Validação**            | Confirma que o produto correto foi construído: *"Estamos construindo o produto certo?"*                     |
| **Caso de Teste (TC)**   | Conjunto de entradas, condições e resultados esperados para verificar um requisito específico               |
| **Anomalia (ANO)**       | Qualquer divergência entre o resultado obtido e o resultado esperado em um caso de teste                    |
| **Critério de Aceitação**| Condição mensurável que define quando um requisito foi atendido                                             |
| **Cobertura de Teste**   | Percentual de requisitos cobertos por ao menos um caso de teste na RTM                                       |

# Tipos de Teste

## Testes Unitário e de Integração

Executados durante o desenvolvimento, antes de qualquer entrega formal.

### Teste Unitário

Verifica o comportamento de uma unidade isolada de código (função, módulo, componente).

- **Objetivo:** detectar bugs na lógica interna antes da integração.
- **Responsável:** desenvolvedor — deve ser escrito junto com o código.
- **Ferramentas:** definidas na especificação do projeto (D001).
- **Critério de conclusão:** cobertura mínima das funções críticas (% definida no D001); todos os testes passam no CI.
- **Artefato:** relatório da ferramenta de testes — rastreado em release.

### Teste de Integração

Verifica a interação entre dois ou mais módulos ou subsistemas.

- **Objetivo:** detectar falhas de interface, comunicação e dependências entre componentes.
- **Responsável:** desenvolvedor ou responsável pelo projeto.
- **Ferramentas:** definidas na especificação do projeto (D001).
- **Critério de conclusão:** todos os fluxos de interface definidos na D003 são executados sem falha.
- **Quando é obrigatório:** sempre que dois ou mais módulos com interfaces formalizadas forem integrados pela primeira vez ou após mudança de interface.

## Teste de Verificação

Responde à pergunta: *"Construímos o produto do jeito certo?"*

Confirma que o sistema implementado atende a cada requisito e especificação definidos no D001 ou D002. É conduzido em ambiente controlado (laboratório / bancada) por meio de um roteiro formal de testes.

- **Objetivo:** cobrir 100% dos `REQ-NNN` com casos de teste rastreáveis no F001.
- **Responsável:** responsável pelo projeto ou engenheiro de testes.
- **Ambiente:** laboratório / bancada com hardware e versão de software controlados e identificados.
- **Método:** para cada `REQ-NNN` do D001/D002, definir um ou mais `TC-NNN` no F001 com pré-condições, passos e resultado esperado explícitos; executar e registrar o resultado.
- **Critério de conclusão:** 100% dos requisitos cobertos na RTM; todos com status **Pass** ou **N/A** justificado; nenhuma anomalia **Alta** em aberto.
- **Artefato:** F001 preenchido — RTM + Log de Testes + Anomalias.

## Teste de Validação

Responde à pergunta: *"Construímos o produto certo?"*

Confirma que o produto funciona corretamente em condições reais de uso, indo além do que os requisitos formais conseguem cobrir. É executado fora do laboratório, em cenários representativos do uso real.

- **Objetivo:** identificar desvios entre o comportamento especificado e o comportamento em uso real, incluindo cenários não antecipados na especificação.
- **Responsável:** [TODO: definir — ex. engenheiro de campo, equipe de produto, cliente piloto]

| Tipo               | Quando usar                                      | Descrição                                                                                                       |
|--------------------|--------------------------------------------------|-----------------------------------------------------------------------------------------------------------------|
| **Produto**        | Etapas iniciais do projeto ou release major      | Instala em clientes selecionados, valida o funcionamento geral do produto e acompanha a operação                |
| **Monitoramento**  | Releases de atualização incremental              | Instala em produtos especificados e acompanha métricas; monitora remotamente à medida que clientes atualizam    |
| **Funcionalidade** | Correções ou features específicas                | Semelhante ao Produto, mas focado em validar uma correção ou funcionalidade particular em clientes específicos  |

O tipo de validação é determinado pelo líder técnico com base no tipo de release, número de novas features e complexidade da mudança. Ver P004 (Processo de Release — Fase 5) para critérios de seleção.

- **Critério de conclusão:** [TODO: definir por tipo — ex. Produto: N dias de operação sem falha crítica e aprovação do cliente; Monitoramento: métricas estáveis por N dias; Funcionalidade: confirmação do cliente afetado]
- **Artefato:** relatório de validação ou registros no D001 (seção Observações) e/ou F001 (Log de Testes identificado com o tipo de validação).

# Etapas do Processo de Teste

## Etapa 1 — Planejamento

**Quando:** ao iniciar o projeto, após o levantamento de requisitos (D001 ou D002 em rascunho).

**Atividades:**
- Identificar quais dos três tipos de teste se aplicam ao projeto (unitário/integração, verificação, validação).
- Estimar esforço de teste (número de casos, complexidade, ambiente necessário).
- Definir o ambiente de cada fase: bancada de desenvolvimento, laboratório controlado e campo.
- Definir critérios de entrada e saída para cada fase de teste.

**Artefato:** seção inicial do F001 preenchida com o planejamento dos testes.

## Etapa 2 — Especificação dos Casos de Teste de Verificação

**Quando:** após os requisitos estarem estáveis no D001/D002 (status mínimo: "Em Revisão").

**Atividades:**
- Para cada `REQ-NNN` no D001/D002, criar ao menos um `TC-NNN` no F001.
- Preencher: pré-condições, passos, resultado esperado e método de verificação.
- Adicionar o `TC-NNN` na RTM do F001 vinculando ao `REQ-NNN`.
- Os testes unitários e de integração são especificados pelo desenvolvedor diretamente no código ou ferramenta de testes — não precisam estar no F001, mas o relatório gerado deve ser referenciado.

**Critério de qualidade de um caso de teste:**
- Reproduzível por outra pessoa sem conhecimento prévio do código.
- Resultado esperado é mensurável (não subjetivo).
- Referencia o `REQ-NNN` que verifica.

## Etapa 3 — Execução

Os três tipos de teste são executados em sequência. A fase seguinte só começa quando a anterior está concluída sem anomalias **Alta** em aberto.

**3.1 — Testes Unitários e de Integração**

**Quando:** durante o desenvolvimento, a cada PR ou ao integrar módulos.

- Executar a suite de testes unitários e de integração.
- Confirmar que o CI passa sem falhas.
- Registrar o relatório gerado como Anexo referenciado no F001.

**3.2 — Testes de Verificação**

**Quando:** após o desenvolvimento estar completo conforme critérios do P002.

- Executar os `TC-NNN` na ordem da RTM do F001.
- Registrar resultado obtido e Pass/Fail em cada caso.
- Coletar evidências (logs, capturas, fotos) e salvar como `ANX-NNN`.
- Abrir `ANO-NNN` para qualquer divergência encontrada.

**Critério de entrada:**
- Todos os casos de teste especificados na RTM.
- Ambiente de laboratório configurado e verificado.
- Versão do software sob teste identificada e registrada no F001.

**3.3 — Testes de Validação**

**Quando:** após os Testes de Verificação encerrados (todos os requisitos em Pass/N/A).

- Executar as modalidades de validação definidas no planejamento (casos de uso, exaustão, campo, cliente piloto).
- Registrar observações no D001 (seção Observações) e/ou no F001 com tipo identificado como "Validação".
- Abrir `ANO-NNN` para falhas críticas encontradas em campo.

**Critério de entrada:**
- Testes de Verificação encerrados com sucesso (Etapa 5 do F001).
- Ambiente de campo ou cliente piloto definido e disponível.

## Etapa 4 — Registro de Resultados e Anomalias

**Quando:** durante e após a execução.

**Atividades:**
- Atualizar o status de cada requisito na RTM após execução do caso de teste correspondente.
- Para cada anomalia (`ANO-NNN`), registrar: data, severidade, causa raiz e ação corretiva.
- Após correção de uma anomalia, re-executar o caso de teste afetado e atualizar o status.

**Severidade de anomalias:**

| Severidade | Impacto                                                                 | Ação                                |
|------------|-------------------------------------------------------------------------|-------------------------------------|
| Alta       | Bloqueia funcionalidade crítica ou não atende requisito obrigatório     | Bloqueia encerramento do projeto    |
| Média      | Impacta funcionalidade mas existe workaround                            | Deve ser resolvida antes do release |
| Baixa      | Inconveniência minor, sem impacto em funcionalidade                     | Pode ser adiada com justificativa   |

## Etapa 5 — Encerramento

**Quando:** após execução de todos os casos de teste e resolução das anomalias.

**Critérios de encerramento de V&V:**

1. Cobertura de teste: 100% dos requisitos com ao menos um TC na RTM.
2. Taxa de aprovação: todos os requisitos com status **Pass** ou **N/A** (justificado).
3. Anomalias: nenhuma anomalia de severidade **Alta** em aberto.
4. Anomalias de severidade **Média** resolvidas ou aceitas formalmente com justificativa registrada.
5. Resumo do F001 preenchido e validado pelo responsável pelo projeto.

**Após encerramento:** notificar o responsável pelo P004 (Integração e Release) que a fase de V&V está concluída.

# Critérios de Qualidade de Documentação de Teste

- O F001 deve ser suficientemente detalhado para permitir re-execução dos testes por outra pessoa.
- Evidências devem ser referenciadas por `ANX-NNN` com caminho explícito.
- Anomalias devem ter causa raiz registrada antes de serem fechadas.
- O campo `status` no front matter YAML do F001 reflete o estado atual: `Em Especificação`, `Em Execução`, `Concluído`.

# Responsabilidades

| Papel               | Responsabilidade                                                                          |
|---------------------|-------------------------------------------------------------------------------------------|
| Desenvolvedor                                   | Escrever e executar testes unitários e de integração; corrigir anomalias atribuídas             |
| Responsável pelo Projeto / Eng. de Testes       | Especificar e executar casos de Teste de Verificação; registrar resultados e anomalias no F001  |
| [TODO: Eng. de Campo / Equipe de Produto]       | Conduzir Testes de Validação em campo e com clientes piloto; registrar observações              |
| Tech Lead / Líder                               | Aprovar o encerramento de V&V; validar cobertura de teste antes do release                      |
