select '[销售预算已导入的分公司]' dim_company,'↓'fyear_budget,'↓'input_time
Union all
select * from(
select dim_company,left(dim_date,4) fyear,convert(nvarchar(16),filling_time,120) input_time
from dbo.fact_sales_amount_budget
where dim_date like '2027%' --and dim_company='天龙股份'
group by dim_company,left(dim_date,4),convert(nvarchar(16),filling_time,120)
--order by convert(nvarchar(16),filling_time,120) 
)t
order by input_time