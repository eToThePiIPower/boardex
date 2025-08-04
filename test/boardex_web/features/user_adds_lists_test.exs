defmodule BoardexWeb.UserAddsListsTest do
  use BoardexWeb.FeatureCase, async: true

  describe "list management" do
    test "user can adds lists to the board", %{conn: conn} do
      conn
      |> visit("/kanban")
      |> click_link("Add another list")
      |> fill_in("Enter list name", with: "On Hold")
      |> click_button("Add list")
      |> assert_has("article h2", text: "On Hold")
    end

    test "user can delete lists", %{conn: conn} do
      conn
      |> visit("/kanban")
      |> click_link("Add another list")
      |> fill_in("Enter list name", with: "On Hold")
      |> click_button("Add list")
      |> assert_has("article h2", text: "On Hold")
      |> within("article#list-on-hold", fn session ->
        session
        |> click_button("Delete list")
      end)
      |> refute_has("article h2", text: "On Hold")
    end

    test "user can cancel the new list form", %{conn: conn} do
      conn
      |> visit("/kanban")
      |> click_link("Add another list")
      |> fill_in("Enter list name", with: "On Hold")
      |> click_button("Cancel new list")
      |> refute_has("article h2", text: "On Hold")
      |> refute_has(".btn", text: "Add list")
    end
  end
end
