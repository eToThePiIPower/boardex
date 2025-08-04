defmodule BoardexWeb.Slugify do
  @doc """
  Generate a slug based on a string.
  The slug should contain only lowercase letters a-z, digits 0-9, and hypens.

  ## Examples

      iex> BoardexWeb.Slugify.slug("On Hold")
      "on-hold"

  """
  def slug(string) do
    string
    |> String.normalize(:nfkd)
    |> String.downcase()
    |> String.trim()
    |> String.replace(~r/[\s_]/, "-")
    |> String.replace(~r/[^a-z0-9-]/, "")
  end
end
