node 'ubuntu-agent-01.fincore.internal' {
  include role::web_server
}

node default {
  include role::base
}
