CREATE TABLE cms.alert (
  id BIGINT NOT NULL AUTO_INCREMENT,
  vendor_type VARCHAR(64) NOT NULL,
  vendor_alert_id VARCHAR(128) NOT NULL,
  primary_user_id VARCHAR(128) NOT NULL,
  status VARCHAR(32) NOT NULL DEFAULT 'NEW',
  risk_level VARCHAR(32) NULL,
  external_risk_score DECIMAL(10, 4) NULL,
  payload_json JSON NOT NULL,
  generated_at DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),

  PRIMARY KEY (id),
  UNIQUE KEY uk_alert_vendor_ref (vendor_type, vendor_alert_id),
  KEY idx_alert_primary_user_status_created (primary_user_id, status, created_at),
  KEY idx_alert_status_vendor_created (status, vendor_type, created_at)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;
