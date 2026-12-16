class profile::base {
  package { 'vim':
    ensure => installed,
  }

  package { 'curl':
    ensure => installed,
  }

  file { '/etc/motd':
    ensure  => file,
    content => "Welcome to FinCore Systems - Managed by Puppet\n",
  }

  service { 'chronyd':
    ensure => running,
    enable => true,
  }
}
