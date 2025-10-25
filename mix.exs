defmodule ChatApi.MixProject do
  use Mix.Project

  def project do
    [
      app: :chat_api,
      version: "0.2.0",
      elixir: "~> 1.17",
      elixirc_paths: elixirc_paths(Mix.env()),
      compilers: [:phoenix] ++ Mix.compilers(),
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps(),
      releases: [
        papercups: [
          include_executables_for: [:unix],
          applications: [chat_api: :permanent]
        ]
      ]
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application do
    [
      mod: {ChatApi.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  # Specifies which paths to compile per environment.
  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  defp deps do
    [
      # Development & Testing
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev], runtime: false},
      {:ex_machina, "~> 2.8", only: [:test]},
      {:mock, "~> 0.3.8", only: :test},
      {:mix_test_watch, "~> 1.2", only: :dev, runtime: false},

      # Phoenix Framework
      {:phoenix, "~> 1.7.18"},
      {:phoenix_ecto, "~> 4.6"},
      {:phoenix_live_dashboard, "~> 0.8"},
      {:phoenix_view, "~> 2.0"},
      {:plug_cowboy, "~> 2.7"},
      
      # Database
      {:ecto_sql, "~> 3.12"},
      {:postgrex, "~> 0.19"},
      {:scrivener_ecto, "~> 2.7"},
      {:paginator, "~> 1.2"},
      
      # Authentication & Authorization
      {:pow, "~> 1.0.39"},
      {:pow_postgres_store, "~> 1.0.0"},
      {:joken, "~> 2.6"},
      {:oauth2, "~> 2.1"},
      
      # HTTP & API
      {:tesla, "~> 1.12"},
      {:hackney, "~> 1.20"},
      {:jason, "~> 1.4"},
      {:corsica, "~> 2.1"},
      
      # Email
      {:swoosh, "~> 1.16"},
      {:gen_smtp, "~> 1.2"},
      {:mail, "~> 0.3"},
      
      # AWS Services
      {:ex_aws, "~> 2.5"},
      {:ex_aws_s3, "~> 2.5"},
      {:ex_aws_lambda, "~> 2.3"},
      {:ex_aws_ses, "~> 2.5"},
      
      # Integrations
      {:stripity_stripe, "~> 3.2"},
      {:google_api_gmail, "~> 0.50"},
      {:customerio, "~> 0.2"},
      {:exponent_server_sdk, "~> 0.2.0"},
      
      # Background Jobs
      {:oban, "~> 2.18"},
      
      # Monitoring & Error Tracking
      {:sentry, "~> 10.9"},
      {:appsignal_phoenix, "~> 2.3"},
      {:telemetry_metrics, "~> 1.0"},
      {:telemetry_poller, "~> 1.1"},
      
      # Utilities
      {:gettext, "~> 0.26"},
      {:uuid, "~> 1.1"},
      {:tzdata, "~> 1.1"},
      {:earmark, "~> 1.4"},
      {:floki, "~> 0.36"},
      {:sweet_xml, "~> 0.7"},
      {:ex_json_schema, "~> 0.10"},
      
      # PubSub
      {:phoenix_pubsub_redis, "~> 3.0"}
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to install project dependencies and perform other setup tasks, run:
  #
  #     $ mix setup
  #
  # See the documentation for `Mix` for more info on aliases.
  defp aliases do
    [
      setup: ["deps.get", "ecto.setup"],
      "ecto.setup": ["ecto.create", "ecto.migrate", "run priv/repo/seeds.exs"],
      "ecto.reset": ["ecto.drop", "ecto.setup"],
      test: ["ecto.create --quiet", "ecto.migrate --quiet", "test"]
    ]
  end
end

