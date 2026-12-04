defmodule EctoPhoneNumber.Mixfile do
  use Mix.Project

  @name "EctoPhoneNumber"
  @description "Phone number type with validation and formatting for Ecto"
  @github_url "https://github.com/freshaengineering/ecto-phone-number"

  def project do
    [
      app: :ecto_phone_number,
      version: "0.4.4",
      elixir: "~> 1.17",
      elixirc_paths: elixirc_paths(Mix.env()),
      build_embedded: Mix.env() == :prod,
      start_permanent: Mix.env() == :prod,
      dialyzer: [
        plt_file: {:no_warn, "priv/plts/dialyzer.plt"}
      ],
      deps: deps(),
      name: @name,
      description: @description,
      package: [
        maintainers: ["Karol Słuszniak"],
        licenses: ["MIT"],
        links: %{
          "GitHub" => @github_url
        }
      ],
      docs: [
        main: "readme",
        extras: ["README.md"],
        source_url: @github_url
      ]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      {:credo, "~> 1.7", only: :dev, runtime: false},
      {:dialyxir, "~> 1.4", only: :dev, runtime: false},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false},
      {:ecto, "~> 2.0 or ~> 3.0"},
      {:ex_phone_number, "~> 0.4"}
    ]
  end
end
