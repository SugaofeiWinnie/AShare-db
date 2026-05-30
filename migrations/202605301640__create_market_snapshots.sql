create database if not exists ashare
  default character set utf8mb4
  default collate utf8mb4_0900_ai_ci;

use ashare;

create table if not exists market_snapshots (
  id bigint not null auto_increment,
  trade_date date not null,
  snapshot_type varchar(24) not null,
  code varchar(32) not null,
  name varchar(128) not null,
  price decimal(18, 4) not null default 0,
  pct decimal(10, 4) not null default 0,
  price_change decimal(18, 4) not null default 0,
  amount decimal(24, 4) not null default 0,
  turnover decimal(10, 4) not null default 0,
  inflow decimal(24, 4) not null default 0,
  trends_json json null,
  sort_order int not null default 0,
  captured_at datetime not null default current_timestamp,
  primary key (id),
  unique key uk_market_snapshot (trade_date, snapshot_type, code),
  key idx_market_snapshot_type_date (snapshot_type, trade_date),
  key idx_market_snapshot_sort (trade_date, snapshot_type, sort_order)
) engine=InnoDB default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;
