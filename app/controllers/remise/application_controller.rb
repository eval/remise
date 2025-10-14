module Remise
  class ApplicationController < ActionController::Base
    def index
      @config = read_config
    end

    protected

    def read_config
      config_path = Rails.root.join("config", "remise.yml")
      return {} unless File.exist?(config_path)

      Nero.load_file(config_path, symbolize_names: true)
    end
  end
end
