const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

  const { Employees } = this.entities;

  // ===== VALIDAÇÃO: antes de criar =====
  this.before('CREATE', Employees, (req) => {
    const funcionario = req.data;

    if (!funcionario.nome || funcionario.nome.trim() === '') {
      return req.error(400, 'O nome é obrigatório.');
    }

    if (funcionario.salario <= 0) {
      return req.error(400, 'O salário deve ser maior que zero.');
    }
  });

  // ===== ENRIQUECIMENTO: depois de ler =====
  this.after('READ', Employees, (funcionarios) => {
    const lista = Array.isArray(funcionarios) ? funcionarios : [funcionarios];

    for (const func of lista) {
      if (func.salario > 5000) {
        func.nome = func.nome + ' ⭐';
      }
    }
  });

});
