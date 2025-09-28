import Config

# Este arquivo é executado sempre que sua aplicação inicia em um ambiente de release (como no Docker).
# Ele serve para carregar configurações a partir de variáveis de ambiente.

# ## Habilitando o servidor web em releases ##
# Esta parte é importante para garantir que o servidor web do Phoenix inicie quando rodamos com Docker.
if System.get_env("PHX_SERVER") do
  # ATENÇÃO: Troque "MeuBackend" pelo nome do seu módulo principal
  config :meu_backend, MeuBackendWeb.Endpoint, server: true
end

# --- Configurações Principais ---

# ## Configura o Banco de Dados ##
# Lê a URL de conexão diretamente da variável de ambiente DATABASE_URL fornecida pelo docker-compose.yml.
# `fetch_env!` garante que a aplicação vai falhar ao iniciar se a variável não estiver presente.
database_url = System.fetch_env!("DATABASE_URL")

# ATENÇÃO: Troque "MeuBackend" pelo nome do seu módulo principal
config :meu_backend, MeuBackend.Repo,
       url: database_url,
       pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10"),
       socket_options: if(System.get_env("ECTO_IPV6") in ~w(true 1), do: [:inet6], else: [])

# ## Configura o Endpoint Web ##
# Lê a chave secreta da variável de ambiente SECRET_KEY_BASE.
secret_key_base = System.fetch_env!("SECRET_KEY_BASE")

# Lê o host e a porta das variáveis de ambiente ou usa valores padrão.
host = System.get_env("PHX_HOST") || "localhost"
port = String.to_integer(System.get_env("PORT") || "4000")

# ATENÇÃO: Troque "MeuBackend" pelo nome do seu módulo principal
config :meu_backend, MeuBackendWeb.Endpoint,
       url: [host: host, port: port],
       secret_key_base: secret_key_base,
         # Configura como os erros da API (em formato JSON) devem ser renderizados
       render_errors: [
         formats: [json: MeuBackendWeb.ErrorJSON],
         layout: false
       ],
         # Configurações para funcionalidades real-time do Phoenix
       pubsub_server: MeuBackend.PubSub,
       live_view: [signing_salt: System.get_env("LIVE_VIEW_SALT")]

# Fim das configurações de runtime.
