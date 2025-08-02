defmodule BoardexWeb.KanbanLive do
  use BoardexWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, show_new_list: false)}
  end

  @impl true
  def handle_event("new-list", _params, socket) do
    {:noreply, assign(socket, show_new_list: true)}
  end

  def handle_event("add-list", _params, socket) do
    {:noreply, assign(socket, show_new_list: false)}
  end
end
