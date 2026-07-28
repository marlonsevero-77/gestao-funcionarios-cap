# Gestão de Funcionários — SAP CAP

Aplicação enterprise full-stack construída com o **SAP Cloud Application Programming Model (CAP)**, implantada no **SAP BTP** com banco de dados **SAP HANA Cloud**, autenticação via **XSUAA** e interface **SAP Fiori Elements**.

> Projeto desenvolvido como estudo aprofundado de desenvolvimento SAP BTP cloud-native, cobrindo toda a stack: modelagem de dados, lógica de negócio, persistência em nuvem, segurança baseada em papéis, deploy multi-target e interface dirigida por metadados.

---

## Arquitetura

A aplicação segue a arquitetura em camadas do CAP, com separação clara entre dados, serviço e interface:

```
┌─────────────────────────────────────────────┐
│         SAP Fiori Elements (UI)             │  ← List Report + Object Page
├─────────────────────────────────────────────┤
│      Serviço OData (GestaoFuncionarios)     │  ← API gerada a partir do modelo CDS
│      + Handlers (validação e enriquecimento) │  ← Lógica de negócio em JavaScript
├─────────────────────────────────────────────┤
│              XSUAA (Segurança)              │  ← Autenticação + papéis Admin/Viewer
├─────────────────────────────────────────────┤
│           SAP HANA Cloud (Banco)            │  ← Persistência via HDI Container
└─────────────────────────────────────────────┘
```

---

## Tecnologias

| Camada | Tecnologia |
|--------|-----------|
| Framework | SAP CAP (Cloud Application Programming Model) |
| Modelagem | CDS (Core Data Services) |
| API | OData V4 |
| Runtime | Node.js |
| Banco de dados | SAP HANA Cloud (via HDI Container) |
| Segurança | XSUAA (OAuth 2.0 / JWT) |
| Interface | SAP Fiori Elements |
| Deploy | MTA (Multi-Target Application) no Cloud Foundry |
| Plataforma | SAP BTP |

---

## Funcionalidades

- **Modelo de dados CDS** — entidade `Funcionarios` com chave UUID, tipada e estruturada
- **Serviço OData V4** — CRUD completo gerado automaticamente a partir do modelo, com suporte a `$filter`, `$select`, `$orderby` e `$top`
- **Lógica de negócio** — handlers de ciclo de vida:
  - `before CREATE` — validação de dados (nome obrigatório, salário positivo), retornando HTTP 400 em caso de erro
  - `after READ` — enriquecimento da resposta (destaque para salários acima de um limite)
- **Segurança baseada em papéis** — controle de acesso declarativo:
  - `Admin` — acesso total (CRUD)
  - `Viewer` — acesso somente leitura
- **Interface Fiori Elements** — List Report com filtros e Object Page com seções de detalhes, construída via anotações (UI dirigida por metadados, sem codificação manual de frontend)

---

## Estrutura do projeto

```
gestao-funcionarios/
├── db/
│   ├── schema.cds              # Modelo de dados (entidade Funcionarios)
│   └── data/                   # Dados de exemplo (CSV)
├── srv/
│   ├── service.cds             # Definição do serviço OData + regras de acesso
│   ├── service.js              # Handlers de lógica de negócio
│   └── annotations.cds         # Anotações de UI (Fiori Elements)
├── app/
│   └── router/                 # Approuter (roteamento e autenticação)
├── mta.yaml                    # Descritor de deploy Multi-Target
├── xs-security.json            # Definição de scopes e papéis (XSUAA)
└── package.json
```

---

## Modelo de dados

```cds
namespace gestao;

entity Funcionarios {
  key ID       : UUID;
  nome         : String(100);
  cargo        : String(100);
  salario      : Decimal(10,2);
  departamento : String(50);
}
```

## Serviço e controle de acesso

```cds
service GestaoFuncionarios @(requires: 'authenticated-user') {

  @restrict: [
    { grant: 'READ', to: 'Viewer' },
    { grant: '*',    to: 'Admin'  }
  ]
  entity Employees as projection on gestao.Funcionarios;
}
```

---

## Como executar localmente

Pré-requisitos: Node.js, `@sap/cds-dk` instalado globalmente.

```bash
# Instalar dependências
npm install

# Rodar em modo desenvolvimento (banco SQLite em memória)
cds watch
```

A aplicação sobe em `http://localhost:4004`, com:
- Serviço OData: `/odata/v4/gestao-funcionarios/Employees`
- Prévia Fiori: link "Fiori preview" na página inicial

Usuários de teste (mocados, apenas desenvolvimento local):

| Usuário | Papel | Permissão |
|---------|-------|-----------|
| `marlon` | Admin | Acesso total |
| `ana` | Viewer | Somente leitura |

---

## Deploy no SAP BTP

```bash
# Empacotar a aplicação (gera o .mtar)
mbt build

# Implantar no Cloud Foundry
cf deploy mta_archives/gestao-funcionarios_1.0.0.mtar
```

O deploy provisiona e conecta automaticamente os três componentes: aplicação Node.js, HDI Container (HANA Cloud) e serviço XSUAA — na ordem correta de dependências.

---

## Aprendizados

Este projeto foi construído camada por camada, com foco em entender cada componente da stack SAP BTP:

- Modelagem de dados com CDS e geração automática de APIs OData
- Implementação de lógica de negócio com handlers de eventos
- Integração com SAP HANA Cloud via HDI Container (isolamento por schema)
- Segurança declarativa com XSUAA e controle de acesso baseado em papéis
- Empacotamento e deploy Multi-Target Application (MTA) no Cloud Foundry
- Construção de interfaces com Fiori Elements através de anotações (metadata-driven)

---

## Autor

**Marlon Severo**
[GitHub](https://github.com/marlonsevero-77)
