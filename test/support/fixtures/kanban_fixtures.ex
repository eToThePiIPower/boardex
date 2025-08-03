defmodule Boardex.KanbanFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Boardex.Kanban` context.
  """

  @doc """
  Generate a list.
  """
  def list_fixture(attrs \\ %{}) do
    {:ok, list} =
      attrs
      |> Enum.into(%{
        name: "some name",
        order: 42
      })
      |> Boardex.Kanban.create_list()

    list
  end
end
