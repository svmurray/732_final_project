create schema `seis-732-508300.project_serving`;

create view `seis-732-508300.project_serving.intersectional_hiring`
as
select updated_date, workforce, report_year, gender_us, 'black' as race, race_black as racial_hires, race_black_change as racial_hiring_change_rate
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select updated_date, workforce, report_year, gender_us, 'asian', race_asian, race_asian_change
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select updated_date, workforce, report_year, gender_us, 'hispanic_latinx', race_hispanic_latinx, race_hispanic_latinx_change
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select updated_date, workforce, report_year, gender_us, 'native_american', race_native_american, race_native_american_change
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select updated_date, workforce, report_year, gender_us, 'white', race_white, race_white_change
from `seis-732-508300.project_curated.intersectional_hiring`;
