# このコードは、事前公開している以下のテンプレートを使用しています(生成AIで作成したコードを含む)
# https://github.com/smkwlab/atcoder-env/blob/main/atcoder-cli-nodejs/elixir/Main.ex
defmodule Main do
  import Bitwise

  def main do
    n = read_integer()
    m = read_integer()

    s = read_string()

    ia = read_integer_array()
    sa = read_string_array()

    read_multi_integer_array()
#    |> read_multi_string_array()
#    |> read_integer_array()
#    |> read_string_array()
    |> solve()
    |> IO.puts
  end

  def solve(n) do

  end


  #
  # helper 関数群
  #
  defmacro get_input do
    quote do
      case Process.get(:input) do
        nil ->
          __input_lines__ =
            "/dev/stdin"
            |> File.read!()
            |> String.split("\n", trim: true)
          Process.put(:input, __input_lines__)
          __input_lines__
        __existing_lines__ ->
          __existing_lines__
      end
    end
  end

  defmacro update_input(new_input) do
    quote do: Process.put(:input, unquote(new_input))
  end

  defmacro pop_line do
    quote do
      [__result__ | __rest__] = get_input()
      Process.put(:input, __rest__)
      __result__
    end
  end

  # 文字列1行読み込み
  @spec read_string() :: String.t
  # in:
  # rikka
  # out:
  # "rikka"
  def read_string, do: pop_line()

  # 整数1行読み込み
  @spec read_integer() :: integer
  # in:
  # 155
  # out:
  # 155 (int)
  def read_integer, do: String.to_integer(read_string())

  # 文字列配列1行読み込み
  @spec read_string_array() :: [String.t]
  # in:
  # rikka akane namiko
  # out:
  # ["rikka", "akane", "namiko"]
  def read_string_array, do: String.split(read_string(), " ", trim: true)

  # 整数配列1行読み込み
  @spec read_integer_array() :: [integer]
  # in:
  # 155 149 150
  # out:
  # [155, 149, 150]
  def read_integer_array do
    read_string()
    |> String.split(" ", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  # 文字列全行読み込み
  @spec read_string_lines() :: [String.t]
  # in:
  # rikka
  # akane
  # namiko
  # out:
  # ["rikka", "akane", "namiko"]
  def read_string_lines do
    all_input = get_input()
    update_input([])
    all_input
  end

  # 整数全行読み込み
  @spec read_integer_lines() :: [integer]
  # in:
  # 155
  # 149
  # 150
  # out:
  # [155, 149, 150]
  def read_integer_lines do
    Enum.map(read_string_lines(), &String.to_integer/1)
  end

  # 2次元文字列配列全行読み込み
  @spec read_multi_string_array() :: [[String.t]]
  # in:
  # rikka akane namiko
  # yume chise mujina
  # out:
  # [["rikka", "akane", "namiko"], ["yume", "chise", "mujina"]]
  def read_multi_string_array do
    Enum.map(read_string_lines(), &String.split(&1, " ", trim: true))
  end

  # 2次元整数配列全行読み込み
  @spec read_multi_integer_array() :: [[integer]]
  # in:
  # 155 149 150
  # 160 144 175
  # out:
  # [[155, 149, 150], [160, 144, 175]]
  def read_multi_integer_array do
    Enum.map(read_string_lines(), fn line ->
      line
      |> String.split(" ", trim: true)
      |> Enum.map(&String.to_integer/1)
    end)
  end

  # 行数指定文字列複数行読み込み
  @spec read_string_lines(integer) :: [String.t]
  # in:
  # rikka
  # akane
  # namiko
  # out: (n=3)
  # ["rikka", "akane", "namiko"]
  def read_string_lines(n) do
    {result, rest} = Enum.split(get_input(), n)
    update_input(rest)
    result
  end

  # 行数指定整数複数行読み込み
  @spec read_integer_lines(integer) :: [integer]
  # in:
  # 155
  # 149
  # 150
  # out:　（n=3）
  # [155, 149, 150]
  def read_integer_lines(n) do
    Enum.map(read_string_lines(n), &String.to_integer/1)
  end

  # 行数指定2次元文字列配列読み込み
  @spec read_multi_string_array(integer) :: [[String.t]]
  # in:
  # rikka akane namiko
  # yume chise mujina
  # out: (n=1)
  # [["rikka", "akane", "namiko"]]
  def read_multi_string_array(n) do
    Enum.map(read_string_lines(n), &String.split(&1, " ", trim: true))
  end

  # 行数指定2次元整数配列読み込み
  @spec read_multi_integer_array(integer) :: [[integer]]
  # in:
  # 155 149 150
  # 160 144 175
  # out: (n=2)
  # [[155, 149, 150], [160, 144, 175]]
  def read_multi_integer_array(n) do
    Enum.map(read_string_lines(n), fn line ->
      line
      |> String.split(" ", trim: true)
      |> Enum.map(&String.to_integer/1)
    end)
  end

  def yesno(true), do: "Yes"
  def yesno(false), do: "No"
end

# 出典(生成AIで作成): https://github.com/smkwlab/atcoder-env/blob/main/atcoder-cli-nodejs/elixir/Main.ex
defmodule MinHeap do
  @moduledoc """
  :atomics ベースのバイナリ min-heap。
  max-heap として使いたい場合は値を負にして push する。
  空のとき peek / pop は nil を返す。
  capacity を超えて push すると ArgumentError になる。
  単一プロセス専用(複数プロセスからの同時操作は不可)。
  使い方:
    h = MinHeap.new(100_000)
    MinHeap.push(h, 3)
    MinHeap.push(h, 1)
    MinHeap.peek(h)  # => 1
    MinHeap.pop(h)   # => 1
  """

  # 位置 1 にサイズ、位置 2..(n+1) がヒープ要素
  def new(capacity), do: :atomics.new(capacity + 1, signed: true)

  def size(h), do: :atomics.get(h, 1)

  def is_empty(h), do: size(h) == 0

  def push(h, val) do
    n = :atomics.add_get(h, 1, 1)
    :atomics.put(h, n + 1, val)
    sift_up(h, n)
  end

  defp sift_up(_h, 1), do: :ok
  defp sift_up(h, i) do
    parent = div(i, 2)
    v = :atomics.get(h, i + 1)
    p = :atomics.get(h, parent + 1)

    if v < p do
      :atomics.put(h, i + 1, p)
      :atomics.put(h, parent + 1, v)
      sift_up(h, parent)
    else
      :ok
    end
  end

  def peek(h), do: if(is_empty(h), do: nil, else: :atomics.get(h, 2))

  def pop(h), do: pop(h, size(h))

  defp pop(_h, 0), do: nil
  defp pop(h, n) do
    root = :atomics.get(h, 2)
    last = :atomics.get(h, n + 1)
    :atomics.put(h, 1, n - 1)

    if n > 1 do
      :atomics.put(h, 2, last)
      sift_down(h, 1, n - 1)
    end

    root
  end

  defp sift_down(h, i, n) do
    left = 2 * i
    right = 2 * i + 1
    v_i = :atomics.get(h, i + 1)

    smallest =
      if left <= n and :atomics.get(h, left + 1) < v_i, do: left, else: i

    smallest =
      if right <= n do
        v_s = :atomics.get(h, smallest + 1)
        if :atomics.get(h, right + 1) < v_s, do: right, else: smallest
      else
        smallest
      end

    if smallest != i do
      v_s = :atomics.get(h, smallest + 1)
      :atomics.put(h, i + 1, v_s)
      :atomics.put(h, smallest + 1, v_i)
      sift_down(h, smallest, n)
    else
      :ok
    end
  end
end

# 出典(生成AIで作成): https://github.com/smkwlab/atcoder-env/blob/main/atcoder-cli-nodejs/elixir/Main.ex
defmodule Deque do
  @moduledoc """
  Erlang の :queue を Elixir 流のパイプラインで使いやすくしたラッパー。
  FIFO キューとしても両端キューとしても使える。
  使い方 (FIFO):
    Deque.new() |> Deque.push_back(1) |> Deque.push_back(2) |> Deque.pop_front()
    # => {{:value, 1}, <deque>}
  """

  defdelegate new, to: :queue
  defdelegate is_empty(q), to: :queue
  defdelegate len(q), to: :queue
  defdelegate to_list(q), to: :queue
  defdelegate from_list(list), to: :queue

  def push_back(q, x), do: :queue.in(x, q)
  def push_front(q, x), do: :queue.in_r(x, q)

  # 戻り値: {{:value, x}, q} | {:empty, q}
  def pop_front(q), do: :queue.out(q)
  def pop_back(q), do: :queue.out_r(q)

  # 戻り値: {:value, x} | :empty
  def peek_front(q), do: :queue.peek(q)
  def peek_back(q), do: :queue.peek_r(q)

  # 空なら nil を返す版
  def pop_front!(q) do
    case :queue.out(q) do
      {{:value, x}, q} -> {x, q}
      {:empty, q}      -> {nil, q}
    end
  end

  def pop_back!(q) do
    case :queue.out_r(q) do
      {{:value, x}, q} -> {x, q}
      {:empty, q}      -> {nil, q}
    end
  end
end
