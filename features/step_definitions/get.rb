Dado('que o usario consulte informações de Funcionarios') do
   @get_url = 'https://dummy.restapiexample.com/api/v1/employees'
end

Quando('ele realizar a pesquisa') do
    @list_employee = HTTParty.get(@get_url)
end

Então('deve retornar uma lista de funcionarios') do
    expect(@list_employee.code).to eql 200
    expect(@list_employee.message).to eql 'OK'
end