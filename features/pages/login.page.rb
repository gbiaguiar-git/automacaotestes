class LoginPage < SitePrism::Page

  set_url '/login' 
  element :emailField, 'input#username' 
  element :passwordField, 'input#password'
  element :loginButton, 'button[type="submit"]'

  def userLogin(email, password)
    
    wait_until_emailField_visible(wait: 10) 
    emailField.set (email)
    passwordField.set (password)
    loginButton.click
  end
end