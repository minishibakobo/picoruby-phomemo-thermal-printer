require_relative "../tools/send_path_check"

namespace :check do
  desc "Fail when a BLE write call appears outside the allowed places"
  task :send_paths do
    SendPathCheck.run(File.expand_path("..", __dir__))
  end
end
