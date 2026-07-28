namespace gestao;

entity Funcionarios {
  key ID       : UUID;
  nome         : String(100);
  cargo        : String(100);
  salario      : Decimal(10,2);
  departamento : String(50);
}