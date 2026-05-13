defmodule NextLS.ApplicationTest do
  use ExUnit.Case, async: false

  test "distribution is configured for loopback before node startup" do
    previous_epmd_address = System.get_env("ERL_EPMD_ADDRESS")
    previous_dist_interface = Application.get_env(:kernel, :inet_dist_use_interface)

    on_exit(fn ->
      if previous_epmd_address do
        System.put_env("ERL_EPMD_ADDRESS", previous_epmd_address)
      else
        System.delete_env("ERL_EPMD_ADDRESS")
      end

      if previous_dist_interface do
        Application.put_env(:kernel, :inet_dist_use_interface, previous_dist_interface)
      else
        Application.delete_env(:kernel, :inet_dist_use_interface)
      end
    end)

    NextLS.Application.configure_distribution()

    assert System.get_env("ERL_EPMD_ADDRESS") == "127.0.0.1"
    assert Application.get_env(:kernel, :inet_dist_use_interface) == {127, 0, 0, 1}
  end
end
