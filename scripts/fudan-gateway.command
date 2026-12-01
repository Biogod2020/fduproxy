#!/bin/zsh
set -eu
gateway_root="$HOME/Library/Application Support/FudanGateway"
gateway_label="gui/$(id -u)/com.jay.fudan-gateway"
action=${1:-status}
case "$action" in
  status)
    if [[ -f "$gateway_root/status.json" ]]; then
      /bin/cat "$gateway_root/status.json"
    else
      print 'Service has not been started yet.'
    fi
    /usr/sbin/lsof -nP -iTCP:1080 -sTCP:LISTEN || true
    ;;
  login)
    "$gateway_root/bin/fudan-login"
    if [[ -f "$gateway_root/client-data.json" ]]; then
      /bin/launchctl kickstart "$gateway_label"
    fi
    ;;
  start)
    if ! /bin/launchctl kickstart "$gateway_label"; then
      /bin/launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/com.jay.fudan-gateway.plist"
    fi
    ;;
  check)
    recoveryVersion=$(/usr/bin/plutil -extract version raw -o - "$gateway_root/status.json" 2>/dev/null || true)
    if [[ "$recoveryVersion" == '1.2' ]]; then
      /bin/launchctl kill SIGUSR1 "$gateway_label"
    else
      "$gateway_root/bin/fudan-supervisor" -check
    fi
    ;;
  stop)
    /bin/launchctl kill SIGTERM "$gateway_label"
    ;;
  *)
    print -u2 'Usage: fudan-gateway.command {status|login|start|stop|check}'
    exit 2
    ;;
esac
