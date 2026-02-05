defmodule SastLabWeb.Router do
  use SastLabWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :put_secure_browser_headers
  end

  scope "/", SastLabWeb do
    pipe_through :browser

    get "/cmd", VulnController, :cmd
    get "/file", VulnController, :file
    get "/sqli", VulnController, :sqli
    get "/ssrf", VulnController, :ssrf
    get "/tls", VulnController, :tls
    get "/secret", VulnController, :secret
    get "/xss", VulnController, :xss
    get "/redir", VulnController, :redirect_me
    get "/cookie", VulnController, :cookie
    get "/form", VulnController, :form
  end
end
