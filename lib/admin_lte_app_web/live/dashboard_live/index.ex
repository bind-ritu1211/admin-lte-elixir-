defmodule AdminLteAppWeb.DashboardLive.Index do
  use AdminLteAppWeb, :live_view

  @impl true
  def render(assigns) do
    ~H"""
    <div class="container-fluid">
      <div class="row">
        <div class="col-lg-4 col-12">
          <div class="small-box bg-info">
            <div class="inner">
              <h3>72%</h3>
              <p>CPU Usage</p>
            </div>

            <div class="icon">
              ⚙️
            </div>
          </div>
        </div>

        <div class="col-lg-4 col-12">
          <div class="small-box bg-success">
            <div class="inner">
              <h3>54%</h3>
              <p>Memory Usage</p>
            </div>

            <div class="icon">
              💾
            </div>
          </div>
        </div>

        <div class="col-lg-4 col-12">
          <div class="small-box bg-warning">
            <div class="inner">
              <h3>1,248</h3>
              <p>Requests/sec</p>
            </div>

            <div class="icon">
              🌐
            </div>
          </div>
        </div>
      </div>

 <div class="row mb-3">
        <div class="col-12">
          <button
            class="btn btn-primary"
            phx-click="show_modal"
          >
            Open System Information
          </button>
        </div>
      </div>

<div :if={@show_modal}>
  <div
    style="
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0,0,0,.5);
      z-index: 9999;
      display: flex;
      align-items: center;
      justify-content: center;
    "
  >
    <div
      style="
        background: white;
        padding: 20px;
        border-radius: 8px;
        width: 500px;
      "
    >
      <h3>System Information</h3>

      <p>AdminLTE Phoenix Dashboard</p>

      <button
        class="btn btn-secondary"
        phx-click="hide_modal"
      >
        Close
      </button>
    </div>
  </div>
</div>
      <div class="row">
        <div class="col-12">
          <div class="card card-primary card-outline elevation-2">
            <div class="card-header">
              <h3 class="card-title">
                Real-Time Application Performance
              </h3>
            </div>

            <div class="card-body">
              <LiveCharts.chart
                id="performance-chart"
                chart={@chart}
              />
            </div>
          </div>
        </div>
      </div>

      <div class="row">
        <div class="col-md-6">
          <div class="card card-success elevation-2">
            <div class="card-header">
              <h3 class="card-title">
                Weekly Requests
              </h3>
            </div>

            <div class="card-body">
              <LiveCharts.chart
                id="sales-bar-chart"
                chart={@bar_chart}
              />
            </div>
          </div>
        </div>

        <div class="col-md-6">
          <div class="card card-warning elevation-2">
            <div class="card-header">
              <h3 class="card-title">
                Traffic Sources
              </h3>
            </div>

            <div class="card-body">
              <LiveCharts.chart
                id="traffic-pie-chart"
                chart={@pie_chart}
              />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    now = System.system_time(:millisecond)

    # Real-time Line Chart
    chart =
      LiveCharts.build(%{
        id: "performance-chart",
        type: :line,
        series: [
          %{
            name: "Server Load",
            data: [
              %{x: now - 5000, y: 35},
              %{x: now - 4000, y: 42},
              %{x: now - 3000, y: 28},
              %{x: now - 2000, y: 67},
              %{x: now - 1000, y: 51},
              %{x: now, y: 73}
            ]
          }
        ],
        options: %{
          chart: %{height: 420},
          stroke: %{
            curve: "smooth",
            width: 3
          },
          xaxis: %{
            type: "datetime"
          },
          yaxis: %{
            min: 0,
            max: 100
          }
        }
      })

    # Bar Chart
    bar_chart =
      LiveCharts.build(%{
        id: "sales-bar-chart",
        type: :bar,
        series: [
          %{
            name: "Requests",
            data: [
              %{x: "Mon", y: 120},
              %{x: "Tue", y: 180},
              %{x: "Wed", y: 95},
              %{x: "Thu", y: 220},
              %{x: "Fri", y: 160}
            ]
          }
        ],
        options: %{
          chart: %{height: 350},
          plotOptions: %{
            bar: %{
              borderRadius: 4
            }
          }
        }
      })

    # Pie Chart
    pie_chart =
      LiveCharts.build(%{
        id: "traffic-pie-chart",
        type: :pie,
        series: [
          %{
            data: [
              %{x: "Desktop", y: 55},
              %{x: "Mobile", y: 35},
              %{x: "Tablet", y: 10}
            ]
          }
        ],
        options: %{
          chart: %{height: 350},
          labels: ["Desktop", "Mobile", "Tablet"],
          legend: %{
            position: "bottom"
          }
        }
      })

    socket =
      socket
      |> assign(:chart, chart)
      |> assign(:show_modal, false)
      |> assign(:bar_chart, bar_chart)
      |> assign(:pie_chart, pie_chart)

    if connected?(socket) do
      :timer.send_interval(1000, self(), :tick)
    end

    {:ok, socket}
  end

  @impl true
  def handle_info(:tick, socket) do
    new_point = %{
      x: System.system_time(:millisecond),
      y: :rand.uniform(100)
    }

    payload = %{
      id: "performance-chart",
      data: [new_point]
    }

    {:noreply, push_event(socket, "live-charts:add-data", payload)}
  end

  @impl true
  def handle_event("show_modal", _params, socket) do
    {:noreply, assign(socket, show_modal: true)}
  end

  @impl true
  def handle_event("hide_modal", _params, socket) do
    {:noreply, assign(socket, show_modal: false)}
  end
end
