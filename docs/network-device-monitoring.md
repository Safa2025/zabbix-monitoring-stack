# Monitoring network devices with SNMP

1. In Zabbix, go to **Data collection > Hosts > Create host**.
2. Set a host name (e.g. `core-switch-01`) and add it to the group **Network devices**.
3. Add an **SNMP interface** with the device IP address, port `161`, SNMPv2 and community `{$SNMP_COMMUNITY}`.
4. Link a template, for example **Cisco IOS by SNMP** or **Network Generic Device by SNMP**.
5. Define the macro `{$SNMP_COMMUNITY}` on the host (avoid the default `public` in production).

## Recommended triggers
| Trigger | Expression idea | Severity |
|---|---|---|
| Device unreachable | ICMP ping fails for 3 minutes | High |
| Interface down | Operational status changed to down | Average |
| High bandwidth | Inbound/outbound traffic > 90% for 15 minutes | Warning |
| High CPU | CPU utilization > 85% for 10 minutes | Warning |

## Notifications
Configure **Alerts > Media types** (e-mail, Telegram or Slack) and create an action that notifies the on-call team for problems with severity **Average** or higher.
