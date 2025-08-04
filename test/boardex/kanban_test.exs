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

    test "get_list!/1 returns the list with given id" do
      list = list_fixture()
      assert Kanban.get_list!(list.id) == list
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

    test "delete_list/1 deletes the list" do
      list = list_fixture()
      refute Boardex.Repo.get(List, list.id) === nil
      assert {:ok, %List{}} = Kanban.delete_list(list)
      assert_raise Ecto.NoResultsError, fn -> Kanban.get_list!(list.id) end
    end

    test "change_list/1 returns a list changeset" do
      list = list_fixture()
      assert %Ecto.Changeset{} = Kanban.change_list(list)
    end
  end

  describe "tasks" do
    alias Boardex.Kanban.Task

    import Boardex.KanbanFixtures

    @invalid_attrs %{name: nil, order: nil}

    test "get_task!/1 returns the task with given id" do
      task = task_fixture()
      assert Kanban.get_task!(task.id) == task
    end

    test "create_task/1 with valid data creates a task" do
      list = list_fixture()
      valid_attrs = %{name: "some name", order: 42, list_id: list.id}

      assert {:ok, %Task{} = task} = Kanban.create_task(valid_attrs)
      assert task.name == "some name"
      assert task.order == 42
    end

    test "create_task/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Kanban.create_task(@invalid_attrs)
    end

    test "delete_task/1 deletes the task" do
      task = task_fixture()
      assert {:ok, %Task{}} = Kanban.delete_task(task)
      assert_raise Ecto.NoResultsError, fn -> Kanban.get_task!(task.id) end
    end

    test "change_task/1 returns a task changeset" do
      task = task_fixture()
      assert %Ecto.Changeset{} = Kanban.change_task(task)
    end
  end
end
