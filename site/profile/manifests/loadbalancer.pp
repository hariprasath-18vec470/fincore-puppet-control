class profile::loadbalancer {
  include profile::base

  file { '/etc/fincore_backends':
    ensure => directory,
    mode   => '0755',
  }

  File <<| tag == 'fincore_web_backend' |>> {
    require => File['/etc/fincore_backends'],
  }
}
