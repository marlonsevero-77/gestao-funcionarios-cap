using GestaoFuncionarios from './service';

annotate GestaoFuncionarios.Employees with @(
  UI: {
    // ===== Cabeçalho da entidade =====
    HeaderInfo: {
      TypeName: 'Funcionário',
      TypeNamePlural: 'Funcionários',
      Title: { Value: nome },
      Description: { Value: cargo }
    },

    // ===== Filtros da lista =====
    SelectionFields: [ departamento, cargo ],

    // ===== Colunas da tabela (List Report) =====
    LineItem: [
      { Value: nome,         Label: 'Nome' },
      { Value: cargo,        Label: 'Cargo' },
      { Value: salario,      Label: 'Salário' },
      { Value: departamento, Label: 'Departamento' }
    ],

    // ===== Campos de identificação =====
    Identification: [
      { Value: nome }
    ],

    // ===== Seções da página de detalhes (Object Page) =====
    Facets: [
      {
        $Type: 'UI.ReferenceFacet',
        ID: 'DadosPessoais',
        Label: 'Dados Pessoais',
        Target: '@UI.FieldGroup#Pessoais'
      },
      {
        $Type: 'UI.ReferenceFacet',
        ID: 'DadosProfissionais',
        Label: 'Dados Profissionais',
        Target: '@UI.FieldGroup#Profissionais'
      }
    ],

    // ===== Grupos de campos =====
    FieldGroup #Pessoais: {
      Data: [
        { Value: nome, Label: 'Nome' }
      ]
    },
    FieldGroup #Profissionais: {
      Data: [
        { Value: cargo,        Label: 'Cargo' },
        { Value: salario,      Label: 'Salário' },
        { Value: departamento, Label: 'Departamento' }
      ]
    }
  }
);
