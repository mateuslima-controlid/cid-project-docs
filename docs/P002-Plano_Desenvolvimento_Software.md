---
title: "Plano de Desenvolvimento de Software"
doc-id: "P002"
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

Este procedimento define as práticas de desenvolvimento de software adotadas pela Engenharia de Firmware da Control iD. Ele regula o uso do controle de versão, a criação e nomenclatura de branches vinculadas a tarefas, o fluxo de Pull Request e os critérios de revisão de código.

O documento complementa o P001 (Controle de Projeto) no eixo de desenvolvimento e deve ser lido em conjunto com o P003 (Testes, Verificação e Validação) e o P004 (Integração e Release).

# Escopo

Aplica-se a todos os projetos de desenvolvimento de software da Engenharia de Produto, incluindo:

- Firmware embarcado de produtos Control iD
- Software de suporte, ferramentas e scripts de automação
- Aplicações internas de engenharia

Não se aplica a projetos de hardware puro (sem componente de software).

# Referências

| Documento | Título                                     | Relação                                          |
|-----------|--------------------------------------------|--------------------------------------------------|
| P001      | Procedimento de Controle de Projeto        | Procedimento raiz — define ciclo de vida geral   |
| P003      | Procedimento de Testes, Verificação e Validação | Critérios de qualidade de código           |
| P004      | Procedimento de Integração e Release       | Critérios de merge e política de versionamento   |

# Gestão de Código-Fonte

## Repositório

- Todos os projetos de software devem ter um repositório Git versionado em **https://github.com/controlid**.
- Cada repositório deve ter um arquivo `README.md` com: propósito, dependências e instruções de build.
- O branch principal de produção é `main` exceto .

## Estratégia de Branches

Adota-se o modelo **Jira Flow simplificado**, as branchs são criadas carregando a identificação da tarefa no nome.

| Branch        | Propósito                                                    | Criado a partir de | Merge para         |
|---------------|--------------------------------------------------------------|--------------------|--------------------|
| `main`        | Código em produção / última release estável                  | —                  | —                  |
| `release`     | Preparação de release (bump de versão, ajustes finais)           | `main`             | `main` |
| `[PROJ-XXX]...` | Desenvolvimento de nova funcionalidade, linkado com tarefas do JIRA. Por Exemplo: IDF-330-implementacao-...                       | `main`             | `main` |

> Sempre que uma branch for mergeada ela deve ser rebasada antes para manter um histórico de "escadinha" no git

## Mensagens de Commit

Os commits devem atodar o prefixo da branch antes das mensagens. Dessa forma é fácil saber os commits relacionados durante rebase. 

É possivel adicionar um tipo opcional:

```
[PROJ-XXX] <tipo>: <descrição curta>

[corpo opcional — o porquê da mudança]
```

**Tipos válidos:**

| Tipo       | Uso                                                              |
|------------|------------------------------------------------------------------|
| `feat`     | Nova funcionalidade                                              |
| `fix`      | Correção de bug                                                  |
| `refactor` | Refatoração sem mudança de comportamento                        |
| `test`     | Adição ou correção de testes                                     |
| `docs`     | Mudanças em documentação                                         |
| `chore`    | Tarefas de manutenção (build, CI, dependências)                  |
| `perf`     | Melhoria de desempenho                                           |

**Exemplos:**

```
[IDF-334] feat: adiciona detecção de flat defeituoso via GPIO

Implementa leitura de status do pino INT do CTP FT6336G.
Se o pino permanecer em LOW após inicialização, dispara
mensagem de erro no display.
```

```
[IDF-335] fix(i2c): corrige timeout de 100ms para 500ms no reset do CTP

Timeout anterior causava falha intermitente em ambientes com
temperatura acima de 45°C.
```

**Regras:**
- Primeira linha: máximo 72 caracteres, no imperativo, sem ponto final.
- Não usar `git commit -m` para mensagens com corpo — usar editor (`git commit`) ou heredoc.
- Referenciar o ID Jira no inicio `[PROJ-NNN]`.

# Integração com Gestão de Tarefas (Jira)

## Ciclo de Vida de uma Task

| Status Jira         | Ação no Git                                               |
|---------------------|-----------------------------------------------------------|
| To Do               | Nenhuma                                                   |
| In Progress         | Criar branch com comando sugerido na seção **Desenvolvimento**  |
| In Review           | Abrir Pull Request                                        |
| Done                | PR aprovado; rebase e merged; branch deletada                     |

## Vinculação Branch → Task

- Todo branch deve referenciar um ID Jira válido.
- O ID Jira deve aparecer no nome do branch.
- Ao abrir o PR, incluir o link da task Jira na descrição.

# Pull Request

## Critérios para Abertura de PR

Um Pull Request só deve ser aberto quando:

1. O desenvolvimento da task está completo, é possivel abrir PR "em andamento", mas deve marcar como "draft".
2. Os testes unitários locais passam sem falhas.
3. O código compila sem erros ou warnings novos introduzidos pelo PR.
4. O branch está atualizado e rebasada na branch main.

## Template de Descrição do PR

O template sugerido é esse (exemplo de PROJ=IDF). Se houver mudança, especificar em D001:

```
Descrição da atividade

Condições de teste:
- teste

Resultado esperado
- resultado

**Tarefa**:  [IDF-XXXX: descrição](https://controlid.atlassian.net/browse/IDF-XXXX)

**Implementação**:
* IDF-XXXX: Access_V6 - controlid/ac
* IDF-XXXX: Access_V6 - controlid/idflexv2-yocto

**Dependência**:
* https://github.com/controlid/ac/pull/1236
* Nenhuma
```


```markdown
## Descrição da atividade

[Descreva a mudança em 2–4 frases. Explique o porquê, não apenas o quê.]

## Condições de teste:

[Descreve as condições necessárias e as preparações de teste]
- Ir em Menu -> Acesso -> OSDP e habilitar
- Cadastrar usuário com ID:1 e um cartão e face
- C1: OSDP em modo ID
- C2: OSDP em modo passthrough

## Resultado esperado
[Com as condições de teste o que devemos esperar]
- Habilitar o OSDP sem erro
- C1: envio do ID do usuário na saída OSDP
- C2: envio do cartão do usuário na saída OSDP

## Tarefa
[Descrição e link da tarefa no JIRA]

## Implementação
[Quais branchs e repositórios estão relacionadas]

## Dependência
[Se este PR depende de outro ser mergeado antes]

```

## Revisão de Código

### Quem deve revisar

- O autor não pode fazer self-approve.
- A tarefa deve ser movida para **Análise** no Jira ao abrir o PR.
- O PR está aprovado quando atender **um** dos critérios abaixo:

| Critério                         | Condição                                                                                   |
|----------------------------------|--------------------------------------------------------------------------------------------|
| Aprovação com teste funcional    | Ao menos **1 revisor** executou o teste funcional da feature/fix e aprovou                |
| Aprovação por análise de código  | **Todos os revisores** aprovaram via análise de código (sem teste funcional obrigatório)  |

> PRs aprovados apenas por análise de código dependem dos testes automatizados da pré-release (P004) para validação funcional.

### O que revisar

| Dimensão            | O que verificar                                                                      |
|---------------------|--------------------------------------------------------------------------------------|
| Corretude           | A lógica está correta? Há casos-borda não tratados?                                 |
| Segurança           | Há vulnerabilidades introduzidas? (buffer overflow, validação de entrada, etc.)     |
| Manutenibilidade    | O código é legível? Nomes de variáveis/funções são claros?                          |
| Compilação    | Código compila e não insere novas mensagens de Warnings                          |
| Testes              | Os testes cobrem os cenários relevantes? Há testes de regressão?                    |
| Padrões             | O código segue as convenções do projeto?     |
| Rastreabilidade     | O commit referencia o ID Jira? O PR descreve o contexto da mudança?                 |

### SLA de revisão

- O prazo máximo de revisão é de 2 semanas e o autor do PR deve lembrar os revisores.
- Reviewers designados devem ser notificados pelos canais de comunicação oficiais.

### Resolução de conflitos de revisão

- Comentários do tipo "sugestão" não bloqueiam o merge — o autor pode aceitar ou justificar a recusa.
- Comentários do tipo "bloqueante" (seguindo de um **Change request** do github) devem ser resolvidos antes do merge.
- Em caso de impasse, o gestor, team lead ou tech lead tem a palavra final.

# Critério de Conclusão de Desenvolvimento

Uma feature ou fix está concluída quando:

1. O PR foi aprovado conforme os critérios de aprovação (teste funcional por 1 revisor, ou análise de código por todos).
2. Os testes unitários passam no CI.
3. Branch rebasa e mergeada
4. O branch foi deletado após o merge.
5. A task Jira foi movida para **Consluida**.

> A resposabilidade do autor do PR é até o item 2. O restane é feito pelo responsável da release (Tech Lead / Líder) que pode solicitar algumas demandas do autor, como por exemplo rebasar e resolver conflitos antes do merge. 
# Responsabilidades

| Papel               | Responsabilidade                                                        |
|---------------------|-------------------------------------------------------------------------|
| Desenvolvedor       | Criar branches seguindo o padrão, abrir PRs completos, responder reviews |
| Revisor             | Revisar PRs dentro do SLA, dar feedback construtivo e rastreável        |
| Tech Lead / Líder   | Garantir conformidade com este procedimento; resolver impasses de revisão; mergear e controlar tarefas |
| QA | Manter pipeline de CI funcional e atualizado; rodar testes de V&V                            |
