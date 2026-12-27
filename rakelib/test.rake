desc "Run the picotest suite and the BLE write path check"
task test: ["test:ruby", "check:send_paths"]

namespace :test do
  desc "Run the picotest suite on the PicoRuby VM. FILTER=<file substring>"
  task :ruby do
    sh "pico", "test", *[ENV["FILTER"]].compact
  end
end
