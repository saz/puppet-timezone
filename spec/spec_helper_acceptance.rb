# frozen_string_literal: true

# This file is completely based on voxpupuli/modulesync_config
require 'voxpupuli/acceptance/spec_helper_acceptance'

configure_beaker do |host|
  case fact('os.family')
  when 'Debian'
    install_puppet_module_via_pmt_on(host, 'puppetlabs-stdlib')
  end
end
