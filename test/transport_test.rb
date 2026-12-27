class TransportTest < Picotest::Test
  def test_transport_compiles_without_being_loaded
    source = File.open("mrblib/phomemo_thermal_printer/transport.rb") { |f| f.read }
    assert_nil eval("if false\n#{source}\nend")
    assert_false Object.const_defined?(:BLE)
  end
end
