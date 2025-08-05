defmodule BoardexWeb.ListFormComponent do
  use BoardexWeb, :live_component

  alias Boardex.Kanban

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.simple_form
        class="flex-1 min-w-56 h-min bg-blue-50 p-4 rounded-lg shadow"
        for={@form}
        phx-target={@myself}
        phx-submit="create-list"
      >
        <.input
          id="new-list-name"
          class="m-2 p-2 block w-full rounded-lg bg-white border-2 border-primary"
          label_class="sr-only"
          field={@form[:name]}
          label="Enter list name"
          placeholder="Enter list name..."
        />
        <div class="mt-4 flex items-center gap-6">
          <.button class="btn-primary">Add list</.button>
          <.link role="button" class="btn btn-xs btn-ghost" phx-click="cancel-list">
            <.icon name="hero-x-mark" class="w-3 h-3" />
            <span class="sr-only">Cancel new list</span>
          </.link>
        </div>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def handle_event("create-list", %{"list" => list}, socket) do
    {:ok, list} = Kanban.create_list(list)
    notify_parent({:added, list})

    {:noreply,
     assign(socket, lists: Kanban.list_lists(preload_tasks: true), show_new_list: false)}
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})


end
