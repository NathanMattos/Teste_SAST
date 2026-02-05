defmodule SastLabWeb.VulnController do
  use SastLabWeb, :controller

  # 1 — Command Injection
  def cmd(conn, %{"cmd" => cmd}) do
    System.cmd("sh", ["-c", cmd])
    text(conn, "ok")
  end

  # 2 — Path Traversal
  def file(conn, %{"path" => path}) do
    {:ok, data} = File.read("/tmp/" <> path)
    text(conn, data)
  end

  # 3 — SQL Injection (string query fake)
  def sqli(conn, %{"id" => id}) do
    query = "SELECT * FROM users WHERE id = " <> id
    text(conn, query)
  end

  # 4 — SSRF
  def ssrf(conn, %{"url" => url}) do
    HTTPoison.get!(url)
    text(conn, "fetched")
  end

  # 5 — TLS insecure
  def tls(conn, %{"url" => url}) do
    HTTPoison.get!(url, [], hackney: [ssl_options: [verify: :verify_none]])
    text(conn, "insecure")
  end

  # 6 — Hardcoded secret
  def secret(conn, _) do
    password = "supersecret123"
    text(conn, password)
  end

  # 7 — XSS (render raw)
  def xss(conn, %{"name" => name}) do
    html(conn, "<h1>Hello #{name}</h1>")
  end

  # 8 — Unsafe redirect
  def redirect_me(conn, %{"url" => url}) do
    redirect(conn, external: url)
  end

  # 9 — Cookie sem flags
  def cookie(conn, _) do
    put_resp_cookie(conn, "session", "123")
    text(conn, "cookie set")
  end

  # 10 — CSRF disabled scenario
  def form(conn, _) do
    html(conn, "<form method='post'><input name='x'></form>")
  end
end
