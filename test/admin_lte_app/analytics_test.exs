defmodule AdminLteApp.AnalyticsTest do
  use AdminLteApp.DataCase

  alias AdminLteApp.Analytics

  describe "dashboards" do
    alias AdminLteApp.Analytics.Dashboard

    import AdminLteApp.AnalyticsFixtures

    @invalid_attrs %{name: nil}

    test "list_dashboards/0 returns all dashboards" do
      dashboard = dashboard_fixture()
      assert Analytics.list_dashboards() == [dashboard]
    end

    test "get_dashboard!/1 returns the dashboard with given id" do
      dashboard = dashboard_fixture()
      assert Analytics.get_dashboard!(dashboard.id) == dashboard
    end

    test "create_dashboard/1 with valid data creates a dashboard" do
      valid_attrs = %{name: "some name"}

      assert {:ok, %Dashboard{} = dashboard} = Analytics.create_dashboard(valid_attrs)
      assert dashboard.name == "some name"
    end

    test "create_dashboard/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Analytics.create_dashboard(@invalid_attrs)
    end

    test "update_dashboard/2 with valid data updates the dashboard" do
      dashboard = dashboard_fixture()
      update_attrs = %{name: "some updated name"}

      assert {:ok, %Dashboard{} = dashboard} = Analytics.update_dashboard(dashboard, update_attrs)
      assert dashboard.name == "some updated name"
    end

    test "update_dashboard/2 with invalid data returns error changeset" do
      dashboard = dashboard_fixture()
      assert {:error, %Ecto.Changeset{}} = Analytics.update_dashboard(dashboard, @invalid_attrs)
      assert dashboard == Analytics.get_dashboard!(dashboard.id)
    end

    test "delete_dashboard/1 deletes the dashboard" do
      dashboard = dashboard_fixture()
      assert {:ok, %Dashboard{}} = Analytics.delete_dashboard(dashboard)
      assert_raise Ecto.NoResultsError, fn -> Analytics.get_dashboard!(dashboard.id) end
    end

    test "change_dashboard/1 returns a dashboard changeset" do
      dashboard = dashboard_fixture()
      assert %Ecto.Changeset{} = Analytics.change_dashboard(dashboard)
    end
  end
end
