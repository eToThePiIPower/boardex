defmodule Boardex.KanbanTest do
  use Boardex.DataCase

  alias Boardex.Kanban

  describe "lists" do
    alias Boardex.Kanban.List

    import Boardex.KanbanFixtures

    @invalid_attrs %{name: nil, order: nil}

    test "list_lists/0 returns all lists" do
      list = list_fixture()
      assert Kanban.list_lists() == [list]
    end

    test "create_list/1 with valid data creates a list" do
      valid_attrs = %{name: "some name", order: 42}

      assert {:ok, %List{} = list} = Kanban.create_list(valid_attrs)
      assert list.name == "some name"
      assert list.order == 42
    end

    test "create_list/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Kanban.create_list(@invalid_attrs)
    end

    test "change_list/1 returns a list changeset" do
      list = list_fixture()
      assert %Ecto.Changeset{} = Kanban.change_list(list)
    end
  end
end
