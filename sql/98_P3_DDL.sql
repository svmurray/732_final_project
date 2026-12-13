create schema `seis-732-508300.project_serving`;

create or replace view `seis-732-508300.project_serving.intersectional_hiring`
as
select load_time, workforce, report_year, gender_us, 'black' as race, race_black as racial_hires, race_black_change as racial_hiring_change_rate
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select load_time, workforce, report_year, gender_us, 'asian', race_asian, race_asian_change
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select load_time, workforce, report_year, gender_us, 'hispanic_latinx', race_hispanic_latinx, race_hispanic_latinx_change
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select load_time, workforce, report_year, gender_us, 'native_american', race_native_american, race_native_american_change
from `seis-732-508300.project_curated.intersectional_hiring`
union distinct
select load_time, workforce, report_year, gender_us, 'white', race_white, race_white_change
from `seis-732-508300.project_curated.intersectional_hiring`;

create or replace view `seis-732-508300.project_serving.non_intersectional_hiring`
as
select load_time, workforce, report_year, 'race: black' as category, race_black as category_hires, race_black_change as category_hiring_change_rate
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'race: asian', race_asian, race_asian_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'race: hispanic_latinx', race_hispanic_latinx, race_hispanic_latinx_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'race: native_american', race_native_american, race_native_american_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'race: white', race_white, race_white_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'gender: us_men', gender_us_men, gender_us_men_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'gender: us_women', gender_us_women, gender_us_women_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'gender: global_men', gender_global_men, gender_global_men_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, 'gender: global_women', gender_global_women, gender_global_women_change
from `seis-732-508300.project_curated.non_intersectional_hiring`
;

create or replace view `seis-732-508300.project_serving.region_non_intersectional_hiring`
as
select load_time, workforce, report_year, region, 'men' as gender, gender_men as gender_hires, gender_men_change as gender_hires_change_rate
from `seis-732-508300.project_curated.region_non_intersectional_hiring`
union distinct
select load_time, workforce, report_year, region, 'women' as gender, gender_women, gender_women_change
from `seis-732-508300.project_curated.region_non_intersectional_hiring`;