# This file is used by Rack-based servers to start the application.

use Yabeda::Prometheus::Exporter

require_relative "config/environment"

run Rails.application
Rails.application.load_server
