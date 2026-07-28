defmodule ExDoctorTest do
  use ExUnit.Case
  doctest ExDoctor
  alias ExDoctor.Example

  test "defines the Erlang Doctor records" do
    assert ExDoctor.tr(index: 1, pid: self(), event: :call) ==
             {:tr, 1, self(), :call, :no_mfa, :undefined, :undefined, :no_info}

    assert ExDoctor.node(module: Example, function: :fib, args: [1], result: {:return, 1}) ==
             {:node, Example, :fib, [1], [], {:return, 1}}
  end
end
