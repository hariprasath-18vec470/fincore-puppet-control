Facter.add(:compliance_status) do
  setcode do
    {
      'tier_managed' => true,
      'os_family'    => Facter.value(:os)['family'],
      'audit_ready'  => File.exist?('/etc/ssh/sshd_config')
    }
  end
end
