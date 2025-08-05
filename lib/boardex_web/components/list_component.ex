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
        <.live_component
          id="new-task-form"
          module={BoardexWeb.TaskFormComponent}
          list_id={@list.id}
        />
      <% else %>
        <.link class="btn btn-ghost btn-secondary" phx-click="new-task" phx-value-listid={@list.id}>
          Add a task
        </.link>
      <% end %>
    </div>
    """
  end
end
