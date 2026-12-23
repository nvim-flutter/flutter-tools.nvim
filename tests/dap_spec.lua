describe("dap setup", function()
  local executable = require("flutter-tools.executable")
  local original_get = executable.get
  local dap

  before_each(function()
    dap = require("dap")
    dap.adapters.dart = nil
    dap.configurations.dart = nil
  end)

  after_each(function() executable.get = original_get end)

  it("registers nothing when no Flutter SDK is found", function()
    executable.get = function(callback) callback(nil) end

    require("flutter-tools.dap").setup(require("flutter-tools.config"))

    assert.is_nil(dap.adapters.dart)
    assert.is_nil(dap.configurations.dart)
  end)
end)
