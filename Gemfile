source "https://rubygems.org"

ruby "3.4.9"

# Bundle edge Rails
gem "rails", "~> 8.1.3"

# Banco de dados e Servidor
gem "pg", "~> 1.1"
gem "puma", ">= 6.0"

# Performance: Novo parser oficial do Ruby 3.4 e carregamento rápido
gem "bootsnap", require: false

gem "jwt"
gem "ransack"

# Mídia: Processamento de imagens (fotos de perfil/posts)
gem "image_processing", "~> 1.2"

# Background Jobs: O novo padrão "No-Redis" do Rails 8
gem "solid_queue"
gem "solid_cache" # Opcional: Cache no banco de dados em vez de Redis

# Autenticação Stateless para Flutter
gem "devise"
gem "devise-jwt"
gem "rack-cors" # Essencial para permitir que o app Flutter acesse a API

gem "ostruct" # remover depois de atualizar o rswag-ui

group :development, :test do
  # Debugging moderno (Substitui o byebug)
  gem "debug", platforms: %i[ mri mingw x64_mingw ]

  # Security tools
  gem "brakeman"
  gem "bundler-audit"
  gem "ruby_audit"

  # Linting & Style
  gem "rubocop-rails", require: false
  gem "rubocop-rails-omakase", require: false

  # Testing Stack
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
  gem "shoulda-matchers"
  gem "simplecov", require: false
end

group :development do
  gem "listen", "~> 3.3"
  gem "pry-rails"

  # Documentação Swagger (Gera o contrato para o Flutter)
  gem "rswag-api"
  gem "rswag-ui"
end