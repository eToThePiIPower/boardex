defmodule BoardexWeb.SlugifyTest do
  use ExUnit.Case

  alias BoardexWeb.Slugify

  describe "slug/1" do
    test "downcases words" do
      assert Slugify.slug("Hello") == "hello"
    end

    test "converts spaces and underscore to hyphens" do
      assert Slugify.slug("Hello Every_one") == "hello-every-one"
    end

    test "trims whitespace" do
      assert Slugify.slug("  No whitespace in front   ") == "no-whitespace-in-front"
    end

    test "drops other characters" do
      assert Slugify.slug("🐈cats are fun!") == "cats-are-fun"
    end

    test "strips accents" do
      assert Slugify.slug("yêṩ leña ﬁ") == "yes-lena-fi"
    end
  end
end
