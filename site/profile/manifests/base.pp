class profile::base (
  String $motd_message = 'Managed by Puppet',
  Array[String] $ntp_servers = ['pool.ntp.org'],
  String $web_package = 'apache2',
  String $web_service = 'apache2',
) {
  file { '/etc/motd':
    ensure  => file,
    content => epp('profile/motd.epp', {
      'message' => $motd_message,
      'fqdn'    => $facts['networking']['fqdn'],
    }),
  }
}
