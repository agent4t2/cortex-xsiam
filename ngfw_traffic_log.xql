dataset = panw_ngfw_traffic_raw
| filter log_type = "TRAFFIC"
| filter source_ip contains "10.180." // [PARAMETER] field to type Source IP or partial Source IP
| filter dest_ip contains "10.212." // [PARAMETER] field to type Destination IP or partial Destination IP
| filter dest_port in (53, 22, 443) // [PARAMETER] selectable list of Destination Ports
| filter action in ("allow", "deny", "reset-both", "drop") // [PARAMETER] selectable list of Actions
| filter source_user contains "" // [PARAMETER] field to type Source User or partial Source User
| filter log_source_name contains "" // [PARAMETER] field to type NGFW Name, Partial NGFW Name or Prisma
| filter rule_matched contains "" // [PARAMETER] field to type Rules name or Partial Rule Name
| fields
    _time as TimeGenerated,
    session_start_time as EventTime,
    app as App,
    action as Action,
    source_ip as Source,
    dest_ip as Destination,
    dest_port as DestPort,
    protocol as Protocol,
    log_source_name as Device,
    source_user as User,
    session_end_reason as Reason,
    url_category as Category,
    rule_matched as Rule,
    bytes_total as TotalBytes
| sort desc EventTime
