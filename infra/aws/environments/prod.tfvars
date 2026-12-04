environment        = "prod"
region             = "us-east-1"
instance_type      = "t3.small" # paid: billed hourly; destroy when done
log_retention_days = 30
enable_sql         = false
enable_postgres    = false
app_mode           = "demo" # demo: offline, no keys; live: real free data sources
