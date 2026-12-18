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

  @@file { "/etc/fincore_backends/${trusted['certname']}_${name}.conf":
    ensure  => file,
    mode    => '0644',
    content => "server ${trusted['certname']} ${facts['networking']['ip']}:${port} check\n",
    tag     => 'fincore_web_backend',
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
