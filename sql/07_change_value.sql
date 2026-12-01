update `seis-732-508300.project_raw.intersectional_hiring`
set race_asian = 0.99
where gender_us = 'women' and workforce = 'leadership' and report_year = 2022;

update `seis-732-508300.project_raw.intersectional_hiring` r
set load_time =  current_timestamp()
from (
  select run_id, row_number() over (partition by gender_us, report_year, workforce) as rn from seis-732-508300.project_raw.intersectional_hiring where gender_us = 'women' and workforce = 'leadership'
) t
where r.gender_us = 'women' and r.workforce = 'leadership'
and t.run_id = r.run_id
and t.rn = 1
;
