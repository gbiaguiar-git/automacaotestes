#language: pt

Funcionalidade: Pesquisar Funcionarios
para averiguar informações 
o usuário do sistema Deseja poder consultar informações dos Funcionarios

Cenario: Buscar informações de Funcionarios
  Dado que o usario consulte informações de Funcionarios
  Quando ele realizar a pesquisa 
  Então deve retornar uma lista de funcionarios
