defmodule AdminLteApp.AnalyticsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `AdminLteApp.Analytics` context.
  """

  @doc """
  Generate a dashboard.
  """
  def dashboard_fixture(attrs \\ %{}) do
    {:ok, dashboard} =
      attrs
      |> Enum.into(%{
        name: "some name"
      })
      |> AdminLteApp.Analytics.create_dashboard()

    dashboard
  end
end
