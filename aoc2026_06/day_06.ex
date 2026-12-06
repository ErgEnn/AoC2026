defmodule Day06 do

  defp remove_edges(_, [{node_id, _}]) do
    node_id
  end

  defp remove_edges(known_edges, candidates) do
    edges = known_edges
    |> Enum.map(fn {node_id, _connections} -> node_id end)
    |> MapSet.new()

    %{true: new_edges, false: new_candidates} = candidates
    |> Enum.group_by(fn {_node_id, connections} ->
      connections
      |> Enum.any?(fn connection -> MapSet.member?(edges, connection) end)
    end)

    remove_edges(new_edges, new_candidates)
  end

  def build_graph(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      [node_id , connections_csv ] = String.split(line, "-")
      connections = String.split(connections_csv, ",")
      {node_id, connections}
    end)
    |> Enum.reduce(Map.new(), fn {node_id, connections},map ->
      new_map = Map.update(map, node_id, connections, fn existing_connections -> existing_connections ++ connections end)
      connections
      |> Enum.reduce(new_map, fn connection, map -> Map.update(map, connection, [node_id], fn connections -> [node_id | connections] end) end)
    end)
  end

  def find_center(graph) do
    %{true: candidates, false: edges} = graph
    |> Enum.group_by(fn {_node_id, connections} -> length(connections)==4 end)

    remove_edges(edges, candidates)
  end

  def solve(input) do
    input
    |>build_graph()
    |>find_center()
  end
end
