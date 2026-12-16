define profile::apache_vhost (
  String $docroot,
  Integer $port = 80,
  String $servername = $title,
) {
  file { "/etc/apache2/sites-available/${title}.conf":
    ensure  => file,
    content => epp('profile/apache_vhost.conf.epp', {
      'servername' => $servername,
      'docroot'    => $docroot,
      'port'       => $port,
    }),
    notify  => Service['apache2'],
  }

  exec { "enable-apache-vhost-${title}":
    command => "/usr/sbin/a2ensite ${title}.conf",
    unless  => "/usr/sbin/a2query -s ${title}",
    notify  => Service['apache2'],
  }
}
