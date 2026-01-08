require 'capybara'
require 'capybara/cucumber'
require 'capybara/rspec'
require 'site_prism'
require 'rspec'
require 'rspec/expectations'
require_relative 'page.initialize.rb'
include RSpec::Matchers

Enviroment = ENV['URL']

World(Page)

Capybara.configure do |config|
  config.default_driver = :selenium_chrome # Abre o Chrome
  config.app_host = Enviroment
  config.default_max_wait_time = 15
end    