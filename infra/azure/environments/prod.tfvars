environment        = "prod"
location           = "francecentral" # a region the Azure for Students subscription allows
app_service_sku    = "B1"            # paid: billed hourly against credit; destroy when done
log_retention_days = 30
enable_sql         = false
enable_postgres    = false
app_mode           = "demo" # demo: offline, no keys; live: real free data sources
