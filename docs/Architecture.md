# Architecture

Following are some brief thoughts about the eventual design of `Boardex`. Since this is a very early stage, everything is subject to change, naturally.

## Basic structure

There should be many `Board`s; each `Board` has many `List`s; each `List` has many `Task`s. A `Task` keeps track of its completion status.

There are many users in the application. Some have privleged roles sudh as `:admin`

Users can belong to many boards through memberships, which keep track of the user's role in that board.

```mermaid
---
config:
  layout: elk
---
erDiagram
  Board["Kanbans.Board"] {
    uuid id PK
    string name
  }
  List["Kanbans.List"] {
    uuid id PK
    uuid board_id FK
    string name
    integer order
  }
  Item["Task.Item"] {
    uuid id PK
    uuid list_id FK
    uuid created_by FK
    uuid completed_by FK
    string description
    enum status ":pending, :done, :dropped"
    integer order
  }

  User["Accounts.User"]:::Accounts {
    uuid id PK
    string email
    enum role ":user, :admin (across all boards)"
  }

  memberships {
    uuid user_id FK
    uuid board_id FK
    enum role ":member, :admin, :owner"
  }

  Board ||--o{ List : has
  List ||--o{ Item : has

  Board 1 to many memberships : allows
  User 1 to many memberships : is
  User 1 to many Item : creates
  User 1 to many Item : completes
  classDef Accounts stroke:#9f9
```
