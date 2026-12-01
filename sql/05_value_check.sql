select * 
from `seis-732-508300.project_serving.intersectional_hiring` 
where racial_hiring_change_rate = 
  (select max(racial_hiring_change_rate) from `seis-732-508300.project_serving.intersectional_hiring`);

select run_id, 
updated_date, 
report_year, 
workforce, 
gender_us, 
race_hispanic_latinx, 
race_hispanic_latinx_change 
from `seis-732-508300.project_curated.intersectional_hiring`
where gender_us = 'women' and workforce = 'leadership' and report_year >=2018 and report_year<=2019
order by report_year;
