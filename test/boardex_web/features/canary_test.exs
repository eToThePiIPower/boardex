defmodule BoardexWeb.CanaryTest do
  use BoardexWeb.FeatureCase, async: true

  test "canary test", %{conn: conn} do
    conn
    |> visit("/")
    |> assert_has("h1", text: "Boardex")
  end
end
