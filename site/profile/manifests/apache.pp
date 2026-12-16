class profile::apache {

  package { 'apache2':
    ensure => installed,
  }

  file { '/var/www/fincore':
    ensure  => directory,
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0755',
    require => Package['apache2'],
  }

  file { '/var/www/fincore/index.html':
    ensure  => file,
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0644',
    content => '<h1>Welcome to FinCore Systems</h1><p>Managed by Puppet Enterprise.</p>',
    require => File['/var/www/fincore'],
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  profile::apache_vhost { 'fincore':
    docroot    => '/var/www/fincore',
    port       => 80,
    servername => 'fincore.internal',
  }
}
