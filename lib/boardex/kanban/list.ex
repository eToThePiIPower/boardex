defmodule Boardex.Kanban.List do
  use Ecto.Schema

  alias Boardex.Kanban
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "lists" do
    field :name, :string
    field :order, :integer

    has_many :tasks, Kanban.Task

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(list, attrs) do
    list
    |> cast(attrs, [:name, :order])
    |> validate_required([:name])
  end
end
