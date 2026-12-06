defmodule Day06Pt2 do

  defp find_distances(_, frontier, _, mapped_nodes) when frontier == %MapSet{} do
    mapped_nodes
  end

  defp find_distances(graph, frontier, dist, mapped_nodes) do
    new_frontier =
      frontier # {24,20}
      |> MapSet.to_list()
      |> Enum.flat_map(fn conn -> Map.get(graph, conn) end)
      |> MapSet.new()
      |> MapSet.difference(Map.get(mapped_nodes, dist - 1))

    new_mapped_nodes = Map.merge(mapped_nodes, %{dist => frontier})
    find_distances(graph, new_frontier, dist + 1, new_mapped_nodes)
  end

  defp find_distances_from_node(graph, {origin_id, origin_conns}) do
    find_distances(graph, MapSet.new(origin_conns), 1, %{0 => MapSet.new([origin_id])})
  end

  defp possible_coordinates({ox, oy}, dist, max) do
    n = {ox, oy+dist}
    e = {ox+dist, oy}
    s = {ox, oy-dist}
    w = {ox-dist, oy}
    [{n,:se},{e,:sw},{s,:nw},{w,:ne}]
    |>Enum.flat_map(fn {origin,dir} -> walk_diagonally(origin,dist,dir) end)
    |>Enum.filter(fn
      {x,y} when x>=0 and x<=max and y>=0 and y <= max -> true
      _ -> false
      end)
    |>MapSet.new()
  end

  defp walk_diagonally(origin, 0, _) do
    [origin]
  end

  defp walk_diagonally({ox,oy}, dist, dir) do
    new_origin = case dir do
      :ne -> {ox+1, oy+1}
      :se -> {ox+1, oy-1}
      :sw -> {ox-1, oy-1}
      :nw -> {ox-1, oy+1}
    end
    [new_origin | walk_diagonally(new_origin, dist - 1, dir)]
  end

  defp find_coordinate(target_id, references, max) do
    references
    |> Enum.map(fn {ref_orig, dists} ->
      dists
      |> Map.to_list()
      |> Enum.find(nil,fn {_dist, ids} -> ids|>MapSet.member?(target_id) end)
      |> then(fn {dist, _id} -> {ref_orig, dist} end)
    end)
    |> Enum.map(fn {origin, dist} -> possible_coordinates(origin, dist, max) end)
    |> Enum.reduce(fn coords, acc -> MapSet.intersection(acc, coords) end)
    |> then(fn set ->
      [coord] = MapSet.to_list(set)
      coord
     end)
  end

  defp gen_alt_coords({x,y} = coords) do
    [coords,{-x,y},{x,-y},{-x,-y},{y,x},{-y,x},{y,-x},{-y,-x}]
  end

  defp adjust_coordspace(coords, adj_idx) do
    gen_alt_coords(coords)|>Enum.at(adj_idx)
  end

  defp find_correct_coordspace_idx({r1x, r1y}, {r2x,r2y}, {l1x, l1y}, {l2x,l2y}) do
    ref_deltas = {r1x-r2x, r1y-r2y}
    local_deltas = {l1x-l2x, l1y-l2y}
    gen_alt_coords(local_deltas)
    |>Enum.find_index(fn opt -> opt==ref_deltas end)
  end

  defp build_offset_vectors(graph, anchors, target) do
    [random_corner | other_corners] = graph
      |>Enum.filter(fn {_, connections} -> length(connections)==2 end)

    rnd_corn_dists = find_distances_from_node(graph, random_corner) # {dist -> {id1, id2, ...} }

    #IO.inspect(random_corner)

    diag_dist = rnd_corn_dists
      |> Map.keys()
      |> Enum.max()

    square_side = Integer.ceil_div((diag_dist+2),2)

    [adj_corn_1, _adj_corn_2] =
      other_corners
      |> Enum.filter(fn {node_id, _} ->
        [far_corner_id] = Map.get(rnd_corn_dists, diag_dist)|>MapSet.to_list()
        node_id != far_corner_id
      end)

    #IO.inspect(adj_corn_1)

    adj_1_dists = find_distances_from_node(graph, adj_corn_1)

    anchors_coords = anchors
    |> Enum.map(fn {anc_id, anc_real_coord} ->
      {anc_id, find_coordinate(anc_id, [{{0,0}, rnd_corn_dists}, {{square_side-1, 0},adj_1_dists}], square_side-1), anc_real_coord}
    end)

    #IO.inspect(anchors_coords)

    target_local_coords = find_coordinate(target, [{{0,0}, rnd_corn_dists}, {{square_side-1, 0},adj_1_dists}], square_side-1)

    #IO.inspect(target_local_coords)

    [{_anc_1_idx, anc_1_local, anc_1_ref}, {_anc_2_idx, anc_2_local, anc_2_ref}, _anc_3] = anchors_coords
    space_idx = find_correct_coordspace_idx(anc_1_ref, anc_2_ref, anc_1_local, anc_2_local)

    {atlx, atly} = _adjusted_target_local = adjust_coordspace(target_local_coords, space_idx)

    {aa1lx, aa1ly}= _adju_anc_1_local = adjust_coordspace(anc_1_local, space_idx)
    {a1rx, a1ry} = anc_1_ref
    {rox, roy} = _ref_origin = {a1rx-aa1lx,a1ry-aa1ly}

    #IO.inspect(ref_origin)

    {rox+atlx, roy+atly}
  end

  # anchors: %{light_id => {x, y}}, target: light ID; returns "x,y"
  def solve(input, anchors, target) do
    graph = Day06.build_graph(input)
    {tx,ty} = _target_coords = build_offset_vectors(graph, anchors, target)
    "#{tx},#{ty}"
  end
end
