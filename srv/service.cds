using gestao from '../db/schema';

service GestaoFuncionarios @(requires: 'authenticated-user') {

  @restrict: [
    { grant: 'READ',   to: 'Viewer' },
    { grant: '*',      to: 'Admin'  }
  ]
  entity Employees as projection on gestao.Funcionarios;
}
