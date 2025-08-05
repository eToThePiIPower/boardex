defmodule BoardexWeb.KanbanLive do
  use BoardexWeb, :live_view

  alias Boardex.Kanban

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       lists: Kanban.list_lists(preload_tasks: true),
       show_new_list: false,
       show_new_task: nil
     )}
  end

  # Lists

  @impl true
  def handle_event("new-list", _params, socket) do
    form = to_form(Kanban.change_list(%Kanban.List{}))
    {:noreply, assign(socket, show_new_task: nil, show_new_list: true, form: form)}
  end

  # def handle_event("create-list", %{"list" => list}, socket) do
  #   Kanban.create_list(list)

  #   {:noreply,
  #    assign(socket, lists: Kanban.list_lists(preload_tasks: true), show_new_list: false)}
  # end

  def handle_event("delete-list", %{"listid" => listid}, socket) do
    list = Kanban.get_list!(listid)
    {:ok, %Kanban.List{id: ^listid}} = Kanban.delete_list(list)
    {:noreply, assign(socket, lists: Kanban.list_lists(preload_tasks: true))}
  end

  def handle_event("cancel-list", _params, socket) do
    {:noreply, assign(socket, show_new_list: false)}
  end

  # Tasks

  @impl true
  def handle_event("new-task", %{"listid" => listid}, socket) do
    {:noreply, assign(socket, show_new_list: false, show_new_task: listid)}
  end

  def handle_event("create-task", %{"task" => task}, socket) do
    Kanban.create_task(task)

    {:noreply,
     assign(socket,
       lists: Kanban.list_lists(preload_tasks: true),
       show_new_list: false,
       show_new_task: nil
     )}
  end

  def handle_event("delete-task", %{"taskid" => taskid}, socket) do
    task = Kanban.get_task!(taskid)
    {:ok, %Kanban.Task{id: ^taskid}} = Kanban.delete_task(task)
    {:noreply, assign(socket, lists: Kanban.list_lists(preload_tasks: true))}
  end

  def handle_event("cancel-task", _params, socket) do
    {:noreply, assign(socket, show_new_task: nil)}
  end

  # Info

  @impl true
  def handle_info({BoardexWeb.ListFormComponent, {:added, _list}}, socket) do
    {:noreply, assign(socket, lists: Kanban.list_lists(preload_tasks: true), show_new_list: false )}
  end
end
