defmodule BoardexWeb.TaskFormComponent do
  use BoardexWeb, :live_component
  alias Boardex.Kanban

  @impl true
  def render(assigns) do
    ~H"""
      <div>
        <.simple_form for={@form} phx-target={@myself} phx-submit="create-task">
          <.input id="new-task-listid" field={@form[:list_id]} type="hidden" />
          <.input
            id="new-task-name"
            field={@form[:name]}
            label="Enter a name for this task"
            class="m-2 p-2 block w-full rounded-lg bg-white border-2"
            label_class="sr-only"
            placeholder="Enter a name for this task..."
          />
          <div class="mt-4 flex items-center gap-6">
            <.button class="btn-primary">Add task</.button>
            <.link role="button" class="btn btn-xs btn-ghost" phx-click="cancel-task">
              <.icon name="hero-x-mark" class="w-3 h-3" />
              <span class="sr-only">Cancel new task</span>
            </.link>
          </div>
        </.simple_form>
      </div>
    """
  end

  @impl true
  def update(assigns, socket) do
    form = Kanban.change_task(%Kanban.Task{}, %{list_id: assigns.list_id}) |> to_form
    {:ok, assign(socket, form: form)}
  end

  @impl true
  def handle_event("create-task", %{"task" => task}, socket) do
    {:ok, task} = Kanban.create_task(task)
    notify_parent({:task_added, task})
    {:noreply, assign(socket, show_new_task: false)}
  end

  defp notify_parent(msg), do: send(self(), {__MODULE__, msg})
end
