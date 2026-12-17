define profile::webserver::vhost (
  Integer $port = 80,
  String $docroot = '/var/www/fincore',
  String $servername = $title,
) {
  file { $docroot:
    ensure => directory,
    mode   => '0755',
  }
  file { "${docroot}/index.html":
    ensure  => file,
    content => "<h1>FinCore Systems - ${servername}</h1>\n",
    require => File[$docroot],
  }
}

class profile::webserver (
  Hash $vhosts = {},
) {
  include profile::base
  package { 'apache2':
    ensure => installed,
  }
  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }
  $vhosts.each |String $name, Hash $cfg| {
    profile::webserver::vhost { $name:
      * => $cfg,
    }
  }
}
