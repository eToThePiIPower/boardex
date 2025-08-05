defmodule BoardexWeb.ListComponent do
  use BoardexWeb, :live_component

  def render(assigns) do
    ~H"""
    <div class="card-body">
      <header class="flex">
        <h2 class="card-title flex-auto">{@list.name}</h2>
        <div class="card-actions justify-end">
          <.link
            class="btn btn-error btn-xs"
            role="button"
            phx-click="delete-list"
            phx-value-listid={@list.id}
          >
            <.icon name="hero-trash h-3 w-3" />
            <span class="sr-only">Delete list</span>
          </.link>
        </div>
      </header>

      <ul class="min-h-[200px] space-y-2">
        <li
          :for={task <- @list.tasks}
          class="flex rounded bg-blue-100 p-2 shadow-sm hover:bg-blue-200"
        >
          <span class="flex-auto">{task.name}</span>
          <div class="justify-end">
            <.link
              role="button"
              phx-click="delete-task"
              phx-value-taskid={task.id}
              class="btn btn-ghost btn-error btn-xs"
            >
              <.icon name="hero-trash h-3 w-3" />
              <span class="sr-only">Delete task</span>
            </.link>
          </div>
        </li>
      </ul>

      <%= if @show_new_task do %>
        <.simple_form for={@form} phx-submit="create-task">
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
      <% else %>
        <.link class="btn btn-ghost btn-secondary" phx-click="new-task" phx-value-listid={@list.id}>
          Add a task
        </.link>
      <% end %>
    </div>

    """
  end

  def update(assigns, socket) do
    form = if assigns.show_new_task do
      to_form(Boardex.Kanban.change_task(%Boardex.Kanban.Task{list_id: socket.assigns.list.id}))
    else
      nil
    end
    assigns = Map.put(assigns, :form, form)
    {:ok, assign(socket, assigns)}
  end
end
