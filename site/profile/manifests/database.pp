class profile::database {

  package { 'postgresql':
    ensure => installed,
  }

  service { 'postgresql':
    ensure  => running,
    enable  => true,
    require => Package['postgresql'],
  }

  postgresql::server::db { 'fincore':
    user     => 'fincore',
    password => 'ChangeThisPassword123!',
    grant    => 'ALL',
  }
}
