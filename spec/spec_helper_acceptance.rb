# frozen_string_literal: true

# This file is completely based on voxpupuli/modulesync_config
require 'voxpupuli/acceptance/spec_helper_acceptance'

configure_beaker do |host|
  case fact('os.family')
  when 'Debian'
    puts on(host, 'puppet module list')
    puts on(host, 'puppet config print modulepath')
    puts on(host, 'puppet describe debconf')
  end
end
