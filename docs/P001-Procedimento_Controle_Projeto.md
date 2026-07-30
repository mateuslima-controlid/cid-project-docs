---
title: "Procedimento de Controle de Projeto"
doc-id: "P001"
doc-version: "01"
date: "DD/MM/AAAA"
author:
  - "[Nome do Autor]"
reviewed-by: "[Nome do Revisor]"
approved-by: "[Nome do Aprovador]"
status: "Rascunho"
area: "Engenharia de Firmware"
---

# Histórico de Revisões

| Versão | Data       | Autor        | Descrição                |
|--------|------------|--------------|--------------------------|
| 01     | DD/MM/AAAA | [Autor]      | Versão inicial.          |

# Objetivo

Este procedimento define o fluxo de controle de projetos de desenvolvimento de produto na Control iD. Ele estabelece quais documentos devem ser criados, em que ordem, como identificá-los e como se relacionam entre si para garantir rastreabilidade do início ao fim do ciclo de desenvolvimento.

O modelo é baseado nos princípios de rastreabilidade da IEC 62304, adaptado para projetos não regulados pela norma — sem análise de risco e outras demandas da norma.

# Escopo

Aplica-se a todos os projetos de desenvolvimento de produto (firmware, hardware ou software embarcado), incluindo:

- Novos produtos ou novas linhas
- Correções relevantes que afetem o comportamento do produto em campo - altera definições de um projeto fechado ou legado
- Investigações formais de falha que resultem em mudança de produto
- Atualizações de especificação ou troca de componentes - altera requisitos e definições de um projeto fechado ou legado

# Nomenclatura e Identificação de Documentos

Todos os documentos seguem o padrão abaixo. O número sequencial é atribuído dentro de cada projeto e o código completo inclui o identificador único do projeto. Esse identificador pode ser usado em espaço de projetos como por exemplo em um um board do JIRA.

> **Exemplo:** `IDF-D001`, `IDF-F001`, `IDF-P001`

| Prefixo | Tipo                   | Descrição                                                                 | Formato     |
|---------|------------------------|---------------------------------------------------------------------------|-------------|
| `PXXX`  | Procedimento           | Documentos normativos que definem como trabalhar. Ex: `P001`, `P002`. Não modifica por projeto.   | Markdown/PDF    |
| `DXXX`  | Especificação          | Documentos de especificação, investigação e relatório. Ex: `D001`.       | Markdown/PDF    |
| `FXXX`  | Formulário             | Planilhas de rastreabilidade, logs e registros. Ex: `F001`.              | Markdown/PDF    |
| `AXXX`  | Anexo                  | Evidências, imagens, arquivos de suporte referenciados por outros docs.  | Qualquer    |

> **Nome do arquivo:** `[PROJ]-[CODIGO]-[titulo-curto].md`
> **Exemplos:** `IDF-D001-especificacao_projeto.md` · `IDF-F001_rtm-testes.md`


# Siglas e Definições

## Códigos de Documento

Os documentos são referenciados ao longo deste e dos demais procedimentos pelos seus códigos. A tabela abaixo consolida todos os códigos existentes e seus títulos oficiais.

| Código | Título Oficial                                  | Template em `docs/`                              |
|--------|-------------------------------------------------|--------------------------------------------------|
| P001   | Procedimento de Controle de Projeto             | `P001-Procedimento_Controle_Projeto.md`          |
| P002   | Plano de Desenvolvimento de Software            | `P002-Plano_Desenvolvimento_Software.md`         |
| P003   | Procedimento de Testes, Verificação e Validação | `P003-Procedimento_Testes_VV.md`                 |
| P004   | Procedimento de Integração e Release            | `P004-Procedimento_Implantacao_Release.md`        |
| D001   | Especificação de Projeto                        | `D001-Especificacao_Projeto-TEMPLATE.md`                               |
| D002   | Especificação de Requisitos                     | `D002-Especificacao_Requisitos-TEMPLATE.md`      |
| D003   | Descrição da Arquitetura de Software            | `D003-Arquitetura_Software-TEMPLATE.md`          |
| D004   | Relatório de Encerramento                       | *(sem template — ver seção "Encerramento" do P001)* |
| F001   | Rastreabilidade e Testes                        | `F001-Formulario_Rastreabilidade-TEMPLATE.md`                               |

> Ao referenciar um documento em texto corrido, usar o código seguido do título: ex. **D001 (Especificação de Projeto)** ou simplesmente **D001** quando o contexto já é claro.

## Identificadores de Elementos

Elementos criados dentro dos documentos seguem um esquema de ID sequencial por projeto:

| Identificador | Significado                              | Documento de origem | Onde é referenciado        |
|---------------|------------------------------------------|---------------------|----------------------------|
| `REQ-NNN`     | Requisito Funcional                      | D001, D002          | RTM do F001                |
| `RNF-NNN`     | Requisito Não Funcional                  | D002                | RTM do F001                |
| `TC-NNN`      | Caso de Teste (Test Case)                | F001                | RTM do F001, ANO-NNN       |
| `ANO-NNN`     | Anomalia                                 | F001                | RTM do F001                |
| `ANX-NNN`     | Anexo (evidência, imagem, arquivo)       | D001, D002, F001    | Localizado em `assets/`    |
| `MOD-NN`      | Módulo de Software                       | D003                | RTM do F001 (col. Módulo)  |
| `COMP-NN`     | Componente de Software                   | D003                | —                          |
| `ADR-NNN`     | Registro de Decisão Arquitetural         | D003                | —                          |

## Acrônimos e Abreviações

| Sigla     | Significado                                     | Contexto de uso                              |
|-----------|-------------------------------------------------|----------------------------------------------|
| SRS       | Software Requirements Specification             | Sinônimo de D002                             |
| SAD       | Software Architecture Description               | Sinônimo de D003                             |
| RTM       | Requirements Traceability Matrix                | Seção do F001                                |
| V&V       | Verificação e Validação                         | P003 — processo de testes                    |
| UAT       | User Acceptance Testing                         | Tipo de teste descrito no P003               |
| ADR       | Architectural Decision Record                   | Seção do D003                                |
| CI        | Continuous Integration                          | Pipeline de build e testes automáticos       |
| PR        | Pull Request                                    | Solicitação de revisão e merge de código     |
| FW        | Firmware                                        | Software embarcado do produto                |
| HW        | Hardware                                        | Componente físico do produto                 |
| RTOS      | Real-Time Operating System                      | Sistema operacional de tempo real            |
| SemVer    | Semantic Versioning                             | Política de versionamento — P004             |
| HW/FW     | Hardware / Firmware                             | Versão combinada de componente               |

## Palavras-Chave de Requisitos

| Palavra   | Significado                                                                     |
|-----------|---------------------------------------------------------------------------------|
| `DEVE`   | **Obrigatório** — o sistema deve atender este requisito sem exceção             |
| `PODE`  | **Recomendado** — o sistema deve atender quando possível; desvio exige justificativa |

> **Atenção:** `PODE` não é sinônimo de `DEVE`. Um requisito `PODE` não cumprido não bloqueia o encerramento do projeto, mas deve ser registrado como decisão documentada.

# Documentos Obrigatórios por Projeto

| Código        | Título                                 | Conteúdo principal                                              | Obrigatoriedade      |
|---------------|----------------------------------------|-----------------------------------------------------------------|----------------------|
| `P001` | Procedimento de Controle de Projeto    | Fluxo, documentos, responsabilidades. Este arquivo.     | Obrigatório          |
| `[PROJ]-D001` | Especificação de Projeto               | Índice central do projeto: objetivo, escopo, requisitos de alto nível, critérios de aceitação e sumário de todos os documentos do projeto. | Obrigatório |
| `[PROJ]-D002` | Especificação de Requisitos (SRS)      | Requisitos funcionais e não funcionais do projeto. Ver template D002. | Conforme necessidade (projetos com requisitos complexos) |
| `[PROJ]-D003` | Descrição da Arquitetura de Software   | Módulos, componentes, interfaces, decisões arquiteturais. Ver template D003. | Conforme necessidade |
| `[PROJ]-D004` | Relatório de Encerramento              | Resultados finais, lições aprendidas, status dos requisitos.    | Recomendado          |
| `[PROJ]-F001` | Rastreabilidade e Testes               | RTM, log de testes, registro de anomalias.                      | Obrigatório          |
| `[PROJ]-AXXX` | Anexos                                 | Fotos, logs, capturas de tela. Referenciar no D001/D002/F001.  | Conforme necessário  |

# Fluxo de Trabalho
Esse fluxo está relacionado a essa documentação. Pode acontecer etapas simultâneas assim como ciclo entre etapas de acordo com o avanço do projeto. Além disso, existem etapas não descritas que não está relacionado diretamente a essas documentações como implantação, desenvolvimento e certificação. 

| #  | Etapa                          | Atividade                                                                                                                                       | Documento gerado / atualizado  |
|----|--------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------|--------------------------------|
| 1  | Abertura do Projeto            | Criar pasta no repositório. Copiar template D001. Preencher identificação do projeto, objetivo e escopo.                                        | D001 — Especificação de Projeto |
| 2  | Levantamento de Requisitos     | Preencher a seção "Requisitos de Alto Nível" do D001. Para projetos complexos, criar D002 (Especificação de Requisitos) com detalhamento completo. | D001 · D002 (se necessário)   |
| 3  | Definição da Arquitetura       | Para projetos com componentes de software relevantes, criar D003 (Descrição da Arquitetura) com módulos, interfaces e ADRs.                     | D003 (se necessário)           |
| 4  | Registro na RTM                | Para cada `REQ-NNN` do D001 (ou D002), adicionar linha na RTM do F001 com módulo afetado e ID do caso de teste previsto.                        | F001 — RTM                     |
| 5  | Criação dos Casos de Teste     | Para cada requisito na RTM, criar o caso de teste no F001 com pré-condições, passos e resultado esperado. Ver P003.                              | F001 — Log de Testes           |
| 6  | Execução dos Testes            | Executar testes conforme P003. Preencher resultado obtido e Pass/Fail. Registrar evidências como Anexos (`ANX-NNN`).                             | F001 — Log de Testes           |
| 7  | Registro de Anomalias          | Abrir `ANO-NNN` no F001 para qualquer divergência. Registrar causa raiz e ação corretiva.                                                       | F001 — Anomalias               |
| 8  | Verificação de Fechamento      | Verificar critérios de encerramento de V&V (P003). Confirmar no Resumo do F001: todos os requisitos em Pass/N/A, nenhuma anomalia Alta aberta.  | F001 — Resumo                  |
| 9  | Atualizar Índice               | Atualizar a seção "Documentos do Projeto" do D001 com o status final de todos os documentos criados.                                            | D001 — Documentos do Projeto   |
| 10 | Encerramento                   | Criar D004 (Relatório de Encerramento). Arquivar documentos. Executar release conforme P004 se aplicável.                                       | D004                           |

# Como Preencher os Documentos

Sempre que um novo projeto passar a ser rastreado, o início do projeto é feito criando as documentações e preenchendo. Essa é uma etapa cíclica então a recomendação é criar e preencher por etapas, mas sempre commitar e registrar o progresso. 

## D001 — Especificação de Projeto

> **Template:** copiar `docs/templates/D001-Especificacao_Projeto-TEMPLATE.md` e renomear para `projects/[PROJ]/[PROJ]-D001-Especificacao_Projeto.md`
>
> O D001 é o **primeiro documento criado em todo projeto** e permanece como índice central durante todo o ciclo de vida.

| Seção                   | O que preencher                                                                                        | Exemplo                                                              |
|-------------------------|--------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------|
| Front matter YAML       | `doc-id`, `title` (fixo: "Especificação de Projeto — …"), `date`, `author`, `status`                 | `doc-id: "IDF-D001"`, `title: "Especificação de Projeto — iDFace V1 3.5"` |
| Identificação do Projeto| Código, produto, versão alvo, responsável, datas de abertura e encerramento.                          | `IDF \| iDFace 3.5" \| v8.6.0 \| Mateus M. \| 08/05/2026` |
| Objetivo                | 2–3 parágrafos: o que o projeto entrega e qual resultado é esperado.                                  | "Investigar e corrigir falhas em painéis touchscreen..."             |
| Escopo                  | Lista explícita do que está dentro e fora do escopo.                                                  | "Dentro: FW V8. Fora: driver de baixo nível do CTP."                |
| Contexto e Justificativa| Histórico, versões HW/FW relevantes, motivação e restrições.                                          | "Aumento de RMAs; CTP substituído em lote 24XX"                     |
| Requisitos de Alto Nível| Tabela `REQ-NNN` com **DEVE**/**PODE**, categoria e prioridade. Detalhar em D002 se necessário.   | `REQ-001 \| Diagnóstico \| Sistema DEVE detectar flat...`           |
| Critérios de Aceitação  | Critério mensurável por `REQ-NNN`.                                                                    | `REQ-001: detectado em 100% dos casos`                              |
| **Documentos do Projeto**| **Tabela-índice com todos os documentos do projeto, seus status e localização no repositório.**      | `[PROJ]-F001 \| RTM e Testes \| Em Execução \| projects/…/F001.md` |
| Riscos e Dependências   | Tabela de riscos com impacto e mitigação.                                                             | `R-001 \| Técnico \| Latência I2C alta \| Alto \| Medir com osciloscópio` |
| Observações e Pendências| Decisões em aberto, itens bloqueados, pontos de atenção.                                             | "Aguardando confirmação de lote do fornecedor"                      |
| Anexos                  | Tabela `ANX-NNN` com descrição e caminho.                                                             | `ANX-001 \| Foto flat danificado \| assets/ANX-001.png`             |

> Este é um documento que será atualizado durante todo o ciclo de vida do projeto. Sempre que um documento, requisito, teste e especificação for alterado ou adicionado, esse arquivo deve ser atualizado. 

## F001 — Rastreabilidade e Testes

> **Template:** copiar `docs/templates/F001-Formulario_Rastreabilidade-TEMPLATE.md` e renomear para `projects/[PROJ]/[PROJ]-F001-Formulario_Rastreabilidade.md`

O F001 tem quatro seções. Preencha nesta ordem:

| Seção          | Quando preencher                                         | Dica                                                                  |
|----------------|----------------------------------------------------------|-----------------------------------------------------------------------|
| RTM            | Ao criar requisitos no D001 (Etapa 3)                    | Status deve refletir o resultado do Log de Testes.                   |
| Log de Testes  | Antes de executar (criar caso) e durante (preencher)     | Setup claro o suficiente para ser repetido por outra pessoa.         |
| Anomalias      | Ao encontrar qualquer divergência nos testes (Etapa 7)   | Severidade Alta bloqueia o encerramento do projeto.                  |
| Resumo         | Leitura — não editar; contar manualmente ou via script   | Checar antes de encerrar: tudo verde?                                |

# Regras Gerais

## Rastreabilidade

- Todo `REQ-NNN` no D001 (ou D002, quando existir) deve ter ao menos um caso de teste `TC-NNN` no F001.
- Todo caso de teste deve referenciar o `REQ-NNN` que verifica.
- Toda anomalia deve referenciar o caso de teste e o requisito afetados.
- Evidências devem ser registradas como `ANX-NNN` na pasta do projeto dentro de `assets` e referenciadas no documento.

## Revisão e Aprovação

- Documentos devem ter pelo menos uma revisão antes de ser marcados como **Aprovado**.
- A aprovação é registrada no front matter YAML (`approved-by`, `status: "Aprovado"`).
- Versão incrementa em 01 a cada revisão: `01`, `02`, `03`...
- Cada revisão gera um commit separado com mensagem descritiva, indicando PROJ e documentos afetados:
  `IDF(D001): adiciona requisitos REQ-003 a REQ-005`

## Estrutura de Pastas no Repositório

```
repo/
├── output                                        ← Saída dos PDFs renderizados
├── docs/
│   ├── _template/                              ← template LaTeX e logo (não editar)
│   ├── templates/                                ← Templates para copiar nos novos projetos
│       ├── D001-Especificacao_Projeto-TEMPLATE.md
│       ├── D002-Especificacao_Requisitos-TEMPLATE.md
│       ├── D003-Arquitetura_Software-TEMPLATE.md
│       ├── F001-Formulario_Rastreabilidade-TEMPLATE.md
│   ├── P001-Procedimento_Controle_Projeto.md
│   ├── P002-Plano_Desenvolvimento_Software.md
│   ├── P003-Procedimento_Testes_VV.md
│   ├── P004-Procedimento_Implantacao_Release.md
├── projects/
│   └── [PROJ]/
│       ├── [PROJ]-D001-Especificacao_Projeto.md       ← obrigatório; índice central do projeto
│       ├── [PROJ]-D002....md                  ← opcional
│       ├── [PROJ]-D003....md                 ← opcional
│       ├── [PROJ]-D004....md                ← recomendado ao encerrar
│       ├── [PROJ]-F001-....md                  ← obrigatório
│       └── assets/                             ← ANX-001.png, ANX-002.drawio ...
├── .github/
│   └── workflows/
│       └── build-docs.yml                      ← CI gera PDFs automaticamente
└── Makefile
```

## Critério de Encerramento

O projeto só pode ser formalmente encerrado quando:

1. Todos os requisitos estiverem com status **Pass** ou **N/A** na RTM.
2. Não houver anomalias abertas de severidade **Alta**.
3. O D004 (relatório de encerramento) estiver preenchido e com status **Aprovado**.

> *Observação*: o encerramento do projeto muda o estado dele para Lançado e passar a seguir os procedimentos de manutenção (TBD)

# Exemplo Completo — Projeto iDFace V1 3.5"

## Identificação do Projeto

| Campo              | Valor                                                      |
|--------------------|------------------------------------------------------------|
| Código do Projeto  | `IDF`                                        |
| Produto            | iDFace 3.5"                                                |
| Escopo             | Desenvolvimento de um leitor facial com tela de 3,5"              |
| Responsável        | Mateus Mangueira                                           |
| Data de Abertura   | 08/05/2026                                                 |

## Documentos Criados

| Código             | Título                                              | Status        | Localização                                              |
|--------------------|-----------------------------------------------------|---------------|----------------------------------------------------------|
| `IDF-D001`      | Especificação de Projeto — iDFace Touchscreen       | Aprovado      | `projects/IDF/IDF-D001-Especificacao-Projeto.md` |
| `IDF-F001`      | Rastreabilidade e Testes — Touchscreen              | Em Execução   | `projects/IDF/IDF-F001-Formulario_Rastreabilidade.md`         |
| `IDF-ANX-001`   | Foto da estrutura                          | Arquivado     | `projects/IDF/assets/ANX-001.png`         |
| `IDF-ANX-002`   | Diagrama de arquitetura                | Arquivado     | `projects/IDF/assets/ANX-002.drawio`         |

## Requisitos Levantados

| ID       | Categoria      | Descrição                                                                              | Prioridade | Status  |
|----------|----------------|----------------------------------------------------------------------------------------|------------|---------|
| REQ-001  | Funcionalidade    | O sistema DEVE detectar faces ao se posicionar na frente do equipamento.          | Alta       | Pass    |
| REQ-002  | Interface | O sistema DEVE ter um sistema WEB.                          | Alta       | Pass    |
| REQ-003  | Funcionalidade    | O sistema DEVE ter feedback sonoro.      | Média      | Pendente|

## Anomalias Registradas
Anomalias são problemas, objeções ou impedimentos que requerem uma reanálise de requisitos e teste para garantir funcionamento. 

| ID       | Req.    | Descrição                                                   | Severidade | Status    |
|----------|---------|-------------------------------------------------------------|------------|-----------|
| ANO-001  | REQ-001 | Detectção de rosto vivo               | Alta       | Resolvida |
| ANO-002  | REQ-002 | Uso excessivo de memória        | Alta       | Resolvida |

As descrições das anomalias deve relacionar os requisitos afetados ou alterados e os testes abrangidos ou criados para correção do problema.

# Referências

- IEC 62304:2006+AMD1:2015 — Medical device software: Software life cycle processes (adaptado)
- Templates: `docs/D001_Template.md`, `docs/F001_Template.md`
- Repositório: [link para pasta compartilhada / GitHub]
