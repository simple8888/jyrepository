--两位数的流水号
select case when (select replace(convert(varchar(10),getdate(),120),'-','')) <>(select left(deliverNo,8) a from ods_export_deliver_notice where deliverNo=(select max(deliverNo) b from ods_export_deliver_notice))then (select replace(convert(varchar(10),getdate(),120),'-','')+'01') else (select max(deliverNo)+1 deliverNo from ods_export_deliver_notice)end DeliverNumber


--三位数的流水号
select case when (select convert(varchar(11),getdate(),112)) <>(select left(deliverNo,8) a from ods_export_deliver_notice where deliverNo=(select max(deliverNo) b from ods_export_deliver_notice))then (select cast((concat(convert(varchar(11),getdate(),112),'001')) as bigint)) else (select max(deliverNo)+1 deliverNo from ods_export_deliver_notice)end DeliverNumber

select * from ods_export_deliver_notice

--三位数的流水号 报价系统
select case when (select convert(varchar(11),getdate(),112)) <>(select left(cusQuoteNo,8) a from ods_bj_project_baseinfo where cusQuoteNo=(select max(cusQuoteNo) b from ods_bj_project_baseinfo))then (select cast((concat(convert(varchar(11),getdate(),112),'001')) as bigint)) else (select max(cast(cusQuoteNo as bigint))+1 cusQuoteNo from ods_bj_project_baseinfo)end DeliverNumber

select * 
from ods_bj_project_baseinfo


select replace(convert(varchar(20),getdate(),112),'-','')

select convert(varchar(11),getdate(),112)

select case when (select replace(convert(varchar(10),getdate(),120),'-','')) <>(select left(deliverNo,8) a from ods_export_deliver_notice where deliverNo=(select max(deliverNo) b from ods_export_deliver_notice))then (select replace(convert(varchar(10),getdate(),120),'-','')+'01') else (select max(deliverNo)+1 deliverNo from ods_export_deliver_notice)end DeliverNumber



----------------------
select * from  ods_balance_sheet_details
where dim_company='廊坊天龙' and faccountnumber like '%1122%' and fyear=2026 and fperiod=8 


select * 
 from  ods_balance_sheet_details
where dim_company='廊坊天龙' and fyear=2026 and (fperiod=8 or fperiod=9) and faccountnumber like '%1122%' and fendbalance<0

select * from  ods_balance_sheet_details
where dim_company='廊坊天龙' and fyear=2026 and fperiod=8 and faccountnumber like '%1122%' and fnumber ='04.0001S' --and fendbalance<0

select * from  ods_balance_sheet_details
where dim_company='廊坊天龙' and fyear=2026 and fperiod=5 and faccountnumber like '%1122%' and fnumber ='18.0011S' 



select dim_company,fyear,fperiod,fnumber,('['+fnumber+']'+FFullName) ffullname,
abs(fendbalance) fendbalance from
(select dim_company,fyear,fperiod,fnumber,ffullname, sum(fendbalance) fendbalance
from "dbo"."ODS_Balance_Sheet_Details" 
where FCurrencyID=0 and dim_company='廊坊天龙' and faccountnumber like '1122.%'
and fnumber<>'*' --应收账款按公司名称求和后的负值 算预收账款，开票和暂估等全放过来
and fyear=left(202608,4) and fperiod<=right(202608,2)
group by  dim_company,fyear,fperiod,fnumber,ffullname
having sum(fendbalance)<0
)u