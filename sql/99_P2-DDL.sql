
create schema if not exists `seis-732-508300.project_raw`;
create schema if not exists `seis-732-508300.project`;
create schema if not exists `seis-732-508300.project_curated`;

create or replace table `seis-732-508300.project_raw.intersectional_hiring`
(
  load_time TIMESTAMP NOT NULL,
  run_id int64 GENERATED ALWAYS AS IDENTITY (START WITH 1 INCREMENT BY 1),
  workforce string, 
  report_year int64 not null, 
  gender_us string, 
  race_asian float64, 
  race_black float64, 
  race_hispanic_latinx float64, 
  race_native_american float64, 
  race_white float64
);
create or replace table `seis-732-508300.project_curated.intersectional_hiring`
(
  run_id int64, 
  load_time timestamp,
  workforce string, 
  report_year int64, 
  gender_us string, 
  race_asian float64, 
  race_black float64, 
  race_hispanic_latinx float64, 
  race_native_american float64, 
  race_white float64,
  race_asian_change float64, 
  race_black_change float64, 
  race_hispanic_latinx_change float64, 
  race_native_american_change float64, 
  race_white_change float64
);

create or replace table `seis-732-508300.project_raw.non_intersectional_hiring`
(
  load_time TIMESTAMP NOT NULL,
  run_id int64 GENERATED ALWAYS AS IDENTITY (START WITH 1 INCREMENT BY 1),
  workforce string,
  report_year int64 not null,
  race_asian float64,
  race_black float64,
  race_hispanic_latinx float64,
  race_native_american float64,
  race_white float64,
  gender_us_women float64,
  gender_us_men float64,
  gender_global_women float64,
  gender_global_men float64
);
create or replace table `seis-732-508300.project_curated.non_intersectional_hiring`
(
  run_id int64,
  load_time timestamp,
  workforce string,
  report_year int64 not null,
  race_asian float64,
  race_black float64,
  race_hispanic_latinx float64,
  race_native_american float64,
  race_white float64,
  gender_us_women float64,
  gender_us_men float64,
  gender_global_women float64,
  gender_global_men float64,
  race_asian_change float64,
  race_black_change float64,
  race_hispanic_latinx_change float64,
  race_native_american_change float64,
  race_white_change float64,
  gender_us_women_change float64,
  gender_us_men_change float64,
  gender_global_women_change float64,
  gender_global_men_change float64
);

create or replace table `seis-732-508300.project_raw.region_non_intersectional_hiring`
(
  load_time TIMESTAMP NOT NULL,
  run_id int64 GENERATED ALWAYS AS IDENTITY (START WITH 1 INCREMENT BY 1),
  workforce string,
  report_year int64 not null,
  region string,
  gender_men float64,
  gender_women float64
);
create or replace table `seis-732-508300.project_curated.region_non_intersectional_hiring`
(
  run_id int64,
  load_time timestamp,
  workforce string,
  report_year int64 not null,
  region string,
  gender_men float64,
  gender_women float64,
  gender_women_change float64,
  gender_men_change float64
);
