defmodule Boardex.Kanban.Task do
  use Ecto.Schema

  alias Boardex.Kanban
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "tasks" do
    field :name, :string
    field :order, :integer

    belongs_to :list, Kanban.List

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(task, attrs) do
    task
    |> cast(attrs, [:name, :order, :list_id])
    |> validate_required([:name, :list_id])
    |> foreign_key_constraint(:list_id)
  end
end
