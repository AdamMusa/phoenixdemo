defmodule PhoenixdemoWeb.ErrorJSONTest do
  use PhoenixdemoWeb.ConnCase, async: true

  test "renders 404" do
    assert PhoenixdemoWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert PhoenixdemoWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
