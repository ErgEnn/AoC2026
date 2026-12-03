defmodule Aoc2026.MixProject do
  use Mix.Project

  # exists so ElixirLS compiles the day_NN.ex modules and shows errors on save
  def project do
    [app: :aoc2026, version: "0.1.0", elixirc_paths: Path.wildcard("aoc2026_*")]
  end
end
