Dir[File.join(File.dirname(__FILE__),'~\..\QA\features\pages\login.page.rb')].each { |file| require file}

module Page

    def login
        @login ||= LoginPage.new
    end
    def home
        @home ||= HomePage.new
    end

    end