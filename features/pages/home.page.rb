class HomePage < SitePrism::Page
  # Este seletor busca qualquer link que contenha "/in/" no endereço (seu perfil)
  element :userName, 'a[href*="/in/"] .t-black', wait: 10
  # Seletor do ícone de início na barra de navegação
  element :navBarHome, '#global-nav', wait: 10

  def checkLoginSuccessful
    # Espera a barra de navegação aparecer (indica que a página carregou)
    wait_until_navBarHome_visible(wait: 15)
    
    # Verifica se o texto do seu nome está presente na página
    # Usar 'have_text' é mais flexível que o 'eql'
    expect(page).to have_text "Gabriela Aguiar"
  end
end