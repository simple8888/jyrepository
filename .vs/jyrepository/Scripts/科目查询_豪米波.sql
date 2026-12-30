--V_TL_sallout  销售出库    V_TL_DB  调拨


--销售出库
select docno,fdate,custname,fnumber,fname,fqty,fprice,fje
from V_TL_sallout 
where fdate between '2026-08-01' and '2026-08-31'

--按日
  select C_YEAR_MONTH_DAY fym 
  from dim_dates

select convert(varchar(10),fdate,111) fdate,sum(fje) je_byday
from V_TL_sallout 
where fdate between '2026-08-01' and '2026-08-31'
group by fdate


  select C_YEAR_MONTH_DAY fym, sum(fje) je_byday
  from HaoMiBo_Linked.ads.dbo.dim_dates a
  left join V_TL_sallout b on a.C_YEAR_MONTH_DAY = convert(varchar(10),b.fdate,111)
  where a.C_YEAR_MONTH_DAY between '2026-08-01' and '2026-08-31'





--按月
select convert(varchar(6),fdate,112) fdate,sum(fje) je_byday
from V_TL_sallout 
--where left(cast(fdate as varchar(7)),7) between '2026-08-01' and '2026-08-31'
group by convert(varchar(6),fdate,112)
order by convert(varchar(6),fdate,112)



--调拨
select stockname,id,docno,fdate,fnumber,fqty,fprice,fje
from V_TL_DB
where fdate between '2026-08-01' and '2026-08-31'

--按日
select fdate,sum(fje) je_byday
from V_TL_DB
where fdate between '2026-08-01' and '2026-08-31'
group by fdate

--按日
select convert(varchar(6),fdate,112) fdate,sum(fje) je_byday
from V_TL_DB
--where fdate between '2026-08-01' and '2026-08-31'
group by convert(varchar(6),fdate,112)


----V_TL_CPLK  增加两列 产品入库金额 20261105

select * from V_TL_CPLK
order by fdate desc

--入库金额按日汇总
select convert(varchar(10),fdate,120) fdate,sum(fje) je_byday 
 from u9c.dbo.V_TL_CPLK 
 where fdate between '2026-08-01' and '2026-08-31'
 group by fdate


 select convert(varchar(10),fdate,120) fdate,sum(fje) je_byday 
 from u9c.dbo.V_TL_CPLK 
 where fdate between '2026-08-01' and '2026-08-31'
 group by convert(varchar(10),fdate,120)

