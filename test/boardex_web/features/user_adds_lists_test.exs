defmodule BoardexWeb.UserAddsListsTest do
  use BoardexWeb.FeatureCase, async: true

  test "user can adds lists to the board", %{conn: conn} do
    conn
    |> visit("/kanban")
    |> click_link("Add another list")
    |> fill_in("Enter list name", with: "On Hold")
    |> click_button("Add list")
    |> assert_has("article h2", text: "On Hold")
  end
end
