create table if not exists stock_reports (
  id bigint primary key auto_increment,
  report_id varchar(64) not null,
  stock_code varchar(16) not null,
  stock_name varchar(64) not null,
  report_date date not null,
  price decimal(18,4) not null default 0,
  pct decimal(10,4) not null default 0,
  verdict varchar(64) not null,
  score int not null default 0,
  ai_generated tinyint(1) not null default 0,
  model varchar(64) not null default '',
  report_json json not null,
  created_at datetime not null default current_timestamp,
  updated_at datetime not null default current_timestamp on update current_timestamp,
  unique key uk_stock_reports_report_id (report_id),
  key idx_stock_reports_code_date (stock_code, report_date desc),
  key idx_stock_reports_created_at (created_at)
) engine=InnoDB default charset=utf8mb4 collate=utf8mb4_unicode_ci;
