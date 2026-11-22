# frozen_string_literal: true

require 'spec_helper'

describe 'timezone', type: :class do
  on_supported_os.each do |os, facts|
    context "on #{os}" do
      let(:params) { {} }
      let(:facts) do
        facts
      end

      it { is_expected.to compile.with_all_deps }

      it { is_expected.to create_class('timezone') }

      context 'when notify_services names an undeclared service' do
        let(:params) { { notify_services: ['timezone-absent'] } }

        it { is_expected.to compile.with_all_deps }
      end

      context 'when notify_services names a declared service' do
        let(:params) { { notify_services: ['cron'] } }
        let(:pre_condition) { "service { 'cron': ensure => 'running' }" }

        it { is_expected.to contain_service('cron').that_subscribes_to('File[/etc/localtime]') }
      end

      context 'when notify_services names a service declared after the class' do
        let(:params) { { notify_services: ['cron'] } }
        let(:post_condition) { "service { 'cron': ensure => 'running' }" }

        it { is_expected.to contain_service('cron').that_subscribes_to('File[/etc/localtime]') }
      end

      context 'when notify_services names a declared service and timezone_file is set' do
        let(:params) { { notify_services: ['cron'], timezone_file: '/etc/timezone-test' } }
        let(:pre_condition) { "service { 'cron': ensure => 'running' }" }

        it { is_expected.to contain_service('cron').that_subscribes_to('File[/etc/timezone-test]') }
      end

      case facts[:os]['family']
      when 'Debian'

        context 'when using default class parameters' do
          it { is_expected.to contain_file('/etc/timezone') }
          it { is_expected.to contain_file('/etc/timezone').with_ensure('file') }
          it { is_expected.to contain_file('/etc/timezone').with_content(%r{Etc/UTC}) }
          it { is_expected.to contain_exec('update_timezone').with_command(%r{^dpkg-reconfigure -f noninteractive tzdata$}) }
          it { is_expected.to contain_package('tzdata').with(ensure: 'present', before: 'File[/etc/localtime]') }
          it { is_expected.to contain_file('/etc/localtime').with(ensure: 'link', target: '/usr/share/zoneinfo/Etc/UTC') }
        end

        context 'when timezone => "Europe/Berlin"' do
          let(:params) { { timezone: 'Europe/Berlin' } }

          it { is_expected.to contain_file('/etc/timezone').with_content(%r{^Europe/Berlin$}) }
          it { is_expected.to contain_file('/etc/localtime').with_target('/usr/share/zoneinfo/Europe/Berlin') }
        end

        context 'when autoupgrade => true' do
          let(:params) { { autoupgrade: true } }

          it { is_expected.to contain_package('tzdata').with_ensure('latest') }
        end

        context 'when ensure => absent' do
          let(:params) { { ensure: 'absent' } }

          it { is_expected.to contain_package('tzdata').with_ensure('present') }
          it { is_expected.to contain_file('/etc/timezone').with_ensure('absent') }
          it { is_expected.to contain_file('/etc/localtime').with_ensure('absent') }
        end

      when 'RedHat'
        case facts[:os]['release']['major']
        when '6'
          context 'redhat/centos 6' do
            context 'when using default class parameters' do
              it { is_expected.to contain_package('tzdata').with(ensure: 'present', before: 'File[/etc/localtime]') }

              it { is_expected.to contain_file('/etc/sysconfig/clock').with_ensure('file') }
              it { is_expected.to contain_file('/etc/sysconfig/clock').with_content(%r{^ZONE="Etc/UTC"$}) }
              it { is_expected.not_to contain_exec('update_timezone') }

              it { is_expected.to contain_file('/etc/localtime').with(ensure: 'link', target: '/usr/share/zoneinfo/Etc/UTC') }
            end

            context 'when timezone => "Europe/Berlin"' do
              let(:params) { { timezone: 'Europe/Berlin' } }

              it { is_expected.to contain_file('/etc/sysconfig/clock').with_content(%r{^ZONE="Europe/Berlin"$}) }
              it { is_expected.to contain_file('/etc/localtime').with_target('/usr/share/zoneinfo/Europe/Berlin') }
            end

            context 'when autoupgrade => true' do
              let(:params) { { autoupgrade: true } }

              it { is_expected.to contain_package('tzdata').with_ensure('latest') }
            end

            context 'when ensure => absent' do
              let(:params) { { ensure: 'absent' } }

              it { is_expected.to contain_package('tzdata').with_ensure('present') }
              it { is_expected.to contain_file('/etc/sysconfig/clock').with_ensure('absent') }
              it { is_expected.to contain_file('/etc/localtime').with_ensure('absent') }
            end
          end
        when '7', '8'
          context 'redhat/centos 7, 8' do
            it { is_expected.not_to contain_file('/etc/sysconfig/clock') }
            it { is_expected.to contain_file('/etc/localtime').with_ensure('link') }
            it { is_expected.to contain_exec('update_timezone').with_command('timedatectl set-timezone Etc/UTC').with_unless('timedatectl status | grep "Timezone:\|Time zone:" | grep -q Etc/UTC') }
          end
        end

      when 'Archlinux'
        context 'archlinux' do
          context 'when using default class parameters' do
            it { is_expected.to contain_package('tzdata').with(ensure: 'present', before: 'File[/etc/localtime]') }

            it { is_expected.not_to contain_file('/etc/sysconfig/clock') }
            it { is_expected.to contain_file('/etc/localtime').with_ensure('link') }
            it { is_expected.to contain_exec('update_timezone').with_command('timedatectl set-timezone Etc/UTC').with_unless('timedatectl status | grep "Timezone:\|Time zone:" | grep -q Etc/UTC') }
          end

          context 'when timezone => "Europe/Berlin"' do
            let(:params) { { timezone: 'Europe/Berlin' } }

            it { is_expected.to contain_file('/etc/localtime').with_target('/usr/share/zoneinfo/Europe/Berlin') }
          end

          context 'when autoupgrade => true' do
            let(:params) { { autoupgrade: true } }

            it { is_expected.to contain_package('tzdata').with_ensure('latest') }
          end

          context 'when ensure => absent' do
            let(:params) { { ensure: 'absent' } }

            it { is_expected.to contain_package('tzdata').with_ensure('present') }
            it { is_expected.to contain_file('/etc/localtime').with_ensure('absent') }
          end
        end

      when 'Gentoo'

        context 'Gentoo' do
          context 'when using default class parameters' do
            it { is_expected.to contain_package('sys-libs/timezone-data').with(ensure: 'present', before: 'File[/etc/localtime]') }

            it { is_expected.to contain_file('/etc/timezone').with_ensure('file') }
            it { is_expected.to contain_file('/etc/timezone').with_content(%r{^Etc/UTC$}) }
            it { is_expected.to contain_exec('update_timezone').with_command(%r{^emerge --config timezone-data$}) }
            it { is_expected.to contain_file('/etc/localtime').with(ensure: 'link', target: '/usr/share/zoneinfo/Etc/UTC') }
          end

          context 'when timezone => "Europe/Berlin"' do
            let(:params) { { timezone: 'Europe/Berlin' } }

            it { is_expected.to contain_file('/etc/timezone').with_content(%r{^Europe/Berlin$}) }
            it { is_expected.to contain_file('/etc/localtime').with_target('/usr/share/zoneinfo/Europe/Berlin') }
          end

          context 'when autoupgrade => true' do
            let(:params) { { autoupgrade: true } }

            it { is_expected.to contain_package('sys-libs/timezone-data').with_ensure('latest') }
          end

          context 'when ensure => absent' do
            let(:params) { { ensure: 'absent' } }

            it { is_expected.to contain_package('sys-libs/timezone-data').with_ensure('present') }
            it { is_expected.to contain_file('/etc/timezone').with_ensure('absent') }
            it { is_expected.to contain_file('/etc/localtime').with_ensure('absent') }
          end
        end

      when 'FreeBSD'
        context 'FreeBSD' do
          context 'when using default class parameters' do
            it { is_expected.to contain_file('/etc/localtime').with(ensure: 'link', target: '/usr/share/zoneinfo/Etc/UTC') }
          end

          context 'when timezone => "Europe/Berlin"' do
            let(:params) { { timezone: 'Europe/Berlin' } }

            it { is_expected.to contain_file('/etc/localtime').with_target('/usr/share/zoneinfo/Europe/Berlin') }
          end

          context 'when autoupgrade => true' do
            let(:params) { { autoupgrade: true } }

            it { is_expected.to compile.with_all_deps }
          end

          context 'when ensure => absent' do
            let(:params) { { ensure: 'absent' } }

            it { is_expected.to contain_file('/etc/localtime').with_ensure('absent') }
          end
        end

      when 'Suse'
        context 'Suse' do
          context 'when using default class parameters' do
            case facts[:os]['release']['major']
            when '11'
              it { is_expected.to contain_file('/etc/sysconfig/clock').with_ensure('file') }
              it { is_expected.to contain_exec('update_timezone').with_command('zic -l Etc/UTC').with(subscribe: 'File[/etc/sysconfig/clock]') }
            else
              it { is_expected.not_to contain_file('/etc/sysconfig/clock') }
              it { is_expected.to contain_exec('update_timezone').with_command('timedatectl set-timezone Etc/UTC').with_unless('timedatectl status | grep "Timezone:\|Time zone:" | grep -q Etc/UTC') }
            end
          end

          context 'when timezone => "Europe/Berlin"' do
            let(:params) { { timezone: 'Europe/Berlin' } }

            it { is_expected.to contain_file('/etc/localtime').with_target('/usr/share/zoneinfo/Europe/Berlin') }
          end

          context 'when autoupgrade => true' do
            let(:params) { { autoupgrade: true } }

            it { is_expected.to compile.with_all_deps }
          end

          context 'when ensure => absent' do
            let(:params) { { ensure: 'absent' } }

            it { is_expected.to contain_file('/etc/localtime').with_ensure('absent') }
          end
        end

      when 'AIX'
        context 'AIX' do
          context 'when using default class parameters' do
            it { is_expected.to contain_exec('update_timezone').with_command('chtz Etc/UTC').with_unless('echo $TZ | grep -q Etc/UTC') }
          end
        end

      else
        pending "There are no tests for #{os} (#{facts[:os]['family']})"
      end
    end
  end
end
