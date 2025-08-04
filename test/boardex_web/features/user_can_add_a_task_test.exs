defmodule BoardexWeb.UserCanAddATaskTest do
  use BoardexWeb.FeatureCase, async: true

  describe "task management" do
    test "user can add a task", %{conn: conn} do
      conn
      |> add_list("To Do")
      |> within("#list-to-do", fn session ->
        session
        |> click_link("Add a task")
        |> fill_in("Enter a name for this task", with: "Do something")
        |> click_button("Add task")
        |> assert_has("li", text: "Do something")
      end)
    end

    test "user can delete a task", %{conn: conn} do
      conn
      |> add_list("To Do")
      |> within("#list-to-do", fn session ->
        session
        |> click_link("Add a task")
        |> fill_in("Enter a name for this task", with: "Do something")
        |> click_button("Add task")
        |> within("li", fn session ->
          session
          |> click_button("Delete task")
        end)
        |> refute_has("li", text: "Do something")
      end)
    end

    test "user can cancel the new task form", %{conn: conn} do
      conn
      |> add_list("To Do")
      |> within("#list-to-do", fn session ->
        session
        |> click_link("Add a task")
        |> fill_in("Enter a name for this task", with: "Do something")
        |> click_button("Cancel new task")
        |> refute_has("li", text: "Do something")
        |> refute_has(".btn", text: "Add task")
      end)
    end
  end

  defp add_list(session, list_name) do
    session
    |> visit("/kanban")
    |> click_link("Add another list")
    |> fill_in("Enter list name", with: list_name)
    |> click_button("Add list")
  end
end
