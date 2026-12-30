
--本年利润  就是所有损益类科目的本年累计发生额加起来  资产负债表用到
select *
from t_Account
where  fnumber like '5%'
order by fnumber


select *
from t_Account
where fdelete=0 --未禁用
and  fnumber like '5%'
order by fnumber

--宁波天龙 损益类科目 5101-5701
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '5101' and '5701' and len(FNumber)=4
order by FNumber


select FNumber,FFullName from t_Account
where FNumber between '6702' and '6703'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber between '6401' and '6701'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber between '6711' and '6901'
order by FNumber


select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6001' and '6301' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6401' and '6711' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6901' and '6901' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '4103' and '4103' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6801' and '6801' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6701' and '6701' and len(FNumber)=4


SELECT '江苏意航' dim_company,FYear,FPeriod,FAccountID,FDetailID,FCurrencyID,FAmountFor,FYtdAmountFor,FAmount,FYtdAmount,FFrameWorkID,FIsAdjustPeriod
FROM t_ProfitAndLoss
where  FCurrencyID=0 and FYear=2025 and FPeriod=1
and FAccountID in(select FAccountID from t_Account
where  FNumber in('6001','6002','6051','6101','6111','6301','6702','6703','6401','6402','6403','6601','6602','6603','6604','6605','6411','6711','6801','6901','4103','6701'
))


select FNumber,FFullName from t_Account
where FFullName like '%处置%'   --主营业务收入
order by FNumber

--test
select FNumber '----FNumber----', FFullName '------FFullName-----------------------' from t_Account
where FNumber like '%5401%' and FDelete=0  
order by FNumber


select FNumber '----FNumber----', FFullName '------FFullName-----------------------' from t_Account
where FFullName like '%主营%'  and FDelete=0 
order by FNumber


select FNumber '----FNumber----', FFullName '------FFullName-----------------------' from t_Account
where FNumber like '%5101%' and FDelete=0  
order by FNumber


select FNumber '----FNumber----', FFullName '------FFullName----------------' from t_Account
where FFullName like '%委外%'  and FDelete=0 
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1501%'  
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2202%'  --and FFullName like '%务%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2801%'  --and FNumber <> '1405.01.08'
order by FNumber


--test
SELECT FNumber,FFullName from t_Account
where FFullName like '%资产处置%' and FDelete=0  
order by FNumber

--1231	其他应收款
--2241	其他应付款

--东莞扣除的科目，理论上其他公司也应该扣除相应的科目
 2202	应付账款 
 2241	其他应付款

 
1123	预付账款  
2121	应付账款    


----fn计算方法 存储在ods_ItemDetail_fn
select * from t_ItemDetail
where f8<=0


select * from t_ItemDetail

--资产负债表科目
select '武汉意航' dim_company,a.* from(
SELECT  t_Balance.FYear,  
 t_Balance.FPeriod,t_ItemDetail.F1,t_ItemDetail.F2,t_ItemDetail.F3,
t_ItemDetail.F4,t_ItemDetail.F5,t_ItemDetail.F8,
t_ItemDetail.F9,t_ItemDetail.F10,t_ItemDetail.F14,   
 t_Balance.FAccountID FAccountID,   
 t_Account.FNumber FAccountNumber,
 t_Account.FFullName FAccountName,   
 t_Account.FGroupID FAccountGroup,   
 t_Account.FLevel FAccountLevel,   
 t_Account.FDetail FAccountDetail,   
 t_Account.FDC,   
 
 t_Balance.FDetailID, 
 t_Balance.FCurrencyID,   
 t_Currency.FNumber FCurrencyNumber,   
 t_Currency.FName FCurrencyName,   
   
 t_Balance.FBeginBalanceFor,   
 t_Balance.FDebitFor,   
 t_Balance.FCreditFor,   
 t_Balance.FYtdDebitFor,   
 t_Balance.FYtdCreditFor,   
 t_Balance.FEndBalanceFor,   
 t_Balance.FBeginBalance,   
 t_Balance.FDebit,   
 t_Balance.FCredit,   
 t_Balance.FYtdDebit,   
 t_Balance.FYtdCredit,   
 t_Balance.FEndBalance,
 t_item.FNumber,
 t_Item.FFullName,
 t_Item.FItemID
FROM  t_Balance,t_Account,t_Currency,t_ItemDetail,t_Item
WHERE  t_Balance.FAccountID = t_Account.FAccountID 
AND t_Balance.FCurrencyID = t_Currency.FCurrencyID and t_Balance.FDetailID= t_ItemDetail.FDetailID and t_ItemDetail.f1=t_Item.FItemID --and ( t_ItemDetail.${fn}<>0 or(t_ItemDetail.${fn}=0 and t_ItemDetail.FDetailID=0) ) --F1 客户核算项目内码
and t_Balance.FCurrencyID=0 and t_Balance.FEndBalance <>0 --and t_Account.FNumber  like '1221%' --and t_Account.FNumber not like '2241%' 

)a
where fyear >= 2024 


----基础信息显示
select * from t_item
where fnumber like 'M9998%'-- FName like '%电脑%'
union all
select * from t_item
where fnumber like 'M9999%'-- FName like '%电脑%'
union all
select * from t_item
where fnumber like 'M057%'-- FName like '%电脑%'

--测试用
select * from t_ItemDetailV  where fitemid=82304 --  FDetailID =7   --1263
select FSQLTableName ,* from  t_ItemClass   where FItemClassID =3012
select FName,FNumber,* from t_Department  --where fname='总经办' 
where FItemID =14273 or fname='总经办'

select * from t_ItemDetail
select * from t_Organization where FItemID=216

select FName,FNumber,* from t_item -- t_Department 
where fname like '%总经办%'

select a.*,(select FName from t_Department  where FItemID =b.FItemID) DepName from t_VoucherEntry a left join t_ItemDetailV b on a.FDetailID=b.FDetailID

--责任中心
select * from t_Base_RespCenter

--宁波责任中心映射表
select * from t_item 
--where fitemclassid=2
--where fnumber like 'RD02' --and fdeleted=0
where fitemclassid=3003 and fnumber like 'RD02%' and fdeleted=0

select * from t_itemclass

select * from t_BASE_Area  --国别地区

select * from t_BASE_CityPort  --城市港口

--制造部
select '['+FNumber+']'+FFullName FWorkshopName from t_item 
where fitemclassid=2 and fnumber like '03%' and fdeleted=0
order by FNumber

--管理部
select '['+FNumber+']'+FFullName FWorkshopName from t_item 
where fitemclassid=2 and fnumber like '01%' and fdeleted=0
order by FNumber

--销售部
select '['+FNumber+']'+FFullName FWorkshopName from t_item 
where fitemclassid=2 and fnumber like '02%' and fdeleted=0
order by FNumber


----链接服务器
select * from sys.servers

select * from whyhfz.LD_ERP_Service_WHYH.dbo.Cost_ZP_JXC

/*方法2，可自己指定服务器的名字，把IP配置在datasrc处，方便引用远程数据库对象的名字；推荐此法
exec sp_addlinkedserver 
@server=N'mf', --任意指定服务器的名字，引用远程数据库对象时用到
@srvproduct=N'', --数据库服务器产品的名字，留空
@provider=N'SQLNCLI',--连Oracle时换成OraOLEDB.Oracle ，连SQL Server是SQLNCLI
@datasrc=N'192.168.216.31'--服务器的IP或名字，最好写IP，避免DNS出错时不能连上
*/

--EXEC sp_dropserver '192.168.216.31',NULL; --删除不用的 链接服务器

   ---- 添加链接服务器的登录信息
   -- EXEC sp_addlinkedsrvlogin 
   --     'LinkedServerName',
   --     'false',
   --     NULL,
   --     'Username',  -- 目标服务器上的登录用户名
   --     'Password'   -- 目标服务器上的登录密码


--
select * from t_Department

--信用期限
select '宁波天龙' dim_company,a.FItemID,a.FNumber,a.FName,a.FIsCreditMgr,a.FPayCondition,b.FName Pay_FName,
case when b.FName like '%[0-9]%' then
replace(isnull(substring(b.FName,patindex('%[0-9]%',b.FName),3),0),'天','') else 0 end as credit_term
from t_Organization a
left join t_PayColCondition b
on a.FPayCondition=b.FID

where a.fnumber='T055'  --客户


--客户区分责任中心
select * from t_PayColCondition
select * from t_Organization  --客户
where fnumber='t163'

select * from t_itemclass

select * from t_item 
where fitemclassid=1  --客户
and ffullnumber ='p053'
           
--t_SubMessage 辅助资料表
select * from t_SubMessage
where finterid='83578' and fname ='TLTC' --and fbrno='0' and fparentid=501

select * from t_Organization  --客户
where ftypeid='83578'  and fnumber='p053'

select * from t_SubMessage


--销售模式 客户表的 FSaleMode 与 t_SubMessage 辅助资料表的 FInterID 关联
select * from t_Organization  --客户
where fnumber='P013' and FSaleMode=1056     

select * from t_SubMessage 
where FInterID=1056  --销售模式

--国家直接取客户表的 FCountry 
select * from t_Organization  --客户
where fnumber='T086' 

select * from t_Organization  --客户
where fname='Robert Bosch SRL' 

select Fnumber,FCountry,s.Fname FSaleMode from t_Organization join t_SubMessage s on t_Organization.FSaleMode=s.FInterID
where fnumber='P013' 

--报价系统
select * from t_Organization  --客户
where fnumber='T004' 

--基础信息_客户表 ods.dbo.ods_bj_base_customer
select '宁波天龙' dim_company,'' dim_date,t.FItemID,t.Fnumber,t.FName,t.FContact,t.FPhone,t.FMobilePhone,t.FPostalCode,s.Fname FSaleMode,
FValueAddRate,t.FCountry,b.fname FPayCondition,
case when b.FName like '%[0-9]%' then replace(isnull(substring(b.FName,patindex('%[0-9]%',b.FName),3),0),'天','') else 0 end as credit_term,
''Salesman
from t_Organization t join t_SubMessage s on t.FSaleMode=s.FInterID
left join t_PayColCondition b
on t.FPayCondition=b.FID
where t.FDeleted=0 and t.fnumber='T004'

order by t.Fnumber

select * from t_SubMessage 
where Fname like '%税%'


----存货账龄  按仓库区分责任中心
select * from t_itemclass


--物料 t_ICItem  FItemID
select * from t_ICItem
where fnumber like 'DG.D25w0910100%'

select * from t_ICItem
where fnumber like 'AA.20001001a0%'

select * from t_ICItem
where fnumber like 'DC.C087210201%'


--基本资料 FItemID ,FDefaultLoc
select * from t_ICItemBase
where FDefaultLoc=111706  --技术中心 TLTC  FItemID=111706

select * from t_ICItemBase
where FDefaultLoc=36053  --模具中心 TLMJ  FItemID=36053

select * from t_ICItemBase
where FDefaultLoc=69466 

--仓库 t_Stock FItemID
select * from t_Stock
--where fitemid=472
where fnumber like '%Y%'  -- Y.01 冲压仓库  属于技术中心 TLTC  FItemID=111706
order by fnumber

select * from t_Stock
--where fitemid=472
where fnumber like '%Z%'  -- Z.01 模具材料仓  属于模具中心 TLMJ  FItemID=36053
order by fnumber

--三个表关联  有漏取
select a.* from t_ICItem a
left join t_ICItemBase b on a.FItemID=b.FItemID
left join t_Stock c on b.FDefaultLoc=c.FItemID 
where c.fname <> '冲压仓库' and c.fname <> '模具材料仓' 
--where a.fnumber like 'DG.D25w0910100%'  --技术中心 TLTC  FItemID=111706
--where a.fnumber like 'DC.C087210201%'  
--where a.fnumber like 'DC.C087016001%' 


--取 NBTL 用差集
select a.* from t_ICItem a
except
select a.* from t_ICItem a
 join t_ICItemBase b on a.FItemID=b.FItemID
 join t_Stock c on b.FDefaultLoc=c.FItemID 
where c.fname = '冲压仓库' 
except
select a.* from t_ICItem a
 join t_ICItemBase b on a.FItemID=b.FItemID
 join t_Stock c on b.FDefaultLoc=c.FItemID 
where c.fname = '模具材料仓' 



----其他业务利润 按客户区分责任中心

Select '宁波天龙' dim_company,b.*,a.FLevel FLevel_Acc,a.FDetail FDetail_Acc,a.FParentID FParentID_Acc,a.FRootID FRootID_Acc,a.FGroupID FGroupID,a.FNumber,a.FFullName,a.FDC
From t_ProfitAndLoss b 
INNER JOIN t_Account a 
ON a.FAccountID = b.FAccountID 
Where b.FCurrencyID = 0  And b.FDetailID = 0 and b.fyear>=2026

select top 10 * From t_ProfitAndLoss

select top 10 * From t_Account

--只能从四大费用表里取到 按客户区分后的 其他业务收入和其他业务支出，不能从利润表（损益表）里取到。利润表里只有营业外收入和营业外支出。
select top 10 * from ods.dbo.ods_financial_expenses



----%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
--销售日报，直接查视图
--辅助系统里查销售出库：上海天海->物流管理->出库统计（集团）

select
UnitName,fpprice,ddprice,jgbprice,fbillno,FRelateInvoiceID,FOrderEntryID,FOrderInterID,aprice,
Fdate,cusnumber,cusname,cbdj,cbje,ftype,itemnumber,itemname,itemmodel,fqty,fstatus,fetryid,
Price,BB,ExchangeRate,xsyfname,'宁波天龙' dim_company
from LD_V_OutTotalQuery
where cusname not like '%天海%' and cusname not like '%天龙%' and cusname not like '%意航%' 
and left(itemnumber,1) not in('A','F') and fstatus<>'0'  --只取审核的
and Year(Fdate) >= 2026  --从2026年开始区分电子和技术中心
and fdeptid <> 62639  --模具
and fdeptname not like '%tltc%' --技术中心
and FDate>='2026-11-01' and FDate<='2026-11-30'


select
UnitName,fpprice,ddprice,jgbprice,fbillno,FRelateInvoiceID,FOrderEntryID,FOrderInterID,aprice,
Fdate,cusnumber,cusname,cbdj,cbje,ftype,itemnumber,itemname,itemmodel,fqty,fstatus,fetryid,
Price,BB,ExchangeRate,xsyfname,'宁波天龙' dim_company,sum(fqty*Price*ExchangeRate) sales_amount
from LD_V_OutTotalQuery
where cusname not like '%天海%' and cusname not like '%天龙%' and cusname not like '%意航%' 
and left(itemnumber,1) not in('A','F') and fstatus<>'0'  --只取审核的
and Year(Fdate) >= 2026  --从2026年开始区分电子和技术中心
and fdeptid <> 62639  --模具
and fdeptname not like '%tltc%' --技术中心
and FDate='2026-11-30'

----直接查视图LD_V_OutTotalQuery->ODS_LD_V_OutTotalQuery
--ODS_ETL->销售金额贴源层增量和调整->销售金额贴源表_技术中心
--即：LD_V_OutTotalQuery->ODS_LD_V_OutTotalQuery
select
'宁波天龙' dim_company,fdate,sum(fqty*Price*ExchangeRate) sales_amount
from LD_V_OutTotalQuery
where cusname not like '%天海%' and cusname not like '%天龙%' and cusname not like '%意航%' 
and left(itemnumber,1) not in('A','F') and fstatus<>'0'  --只取审核的
and Year(Fdate) >= 2026  --从2026年开始区分电子和技术中心
and fdeptid <> 62639  --模具
and fdeptname not like '%tltc%' --技术中心
and FDate='2026-11-30'
group by FDate

select 
UnitName,fpprice,ddprice,jgbprice,fbillno,FRelateInvoiceID,FOrderEntryID,FOrderInterID,aprice,
Fdate,cusnumber,cusname,cbdj,cbje,ftype,itemnumber,itemname,itemmodel,fqty,fstatus,fetryid,
Price,BB,ExchangeRate,xsyfname,'技术中心' dim_company,(fqty*Price*ExchangeRate) sales_amount
from LD_V_OutTotalQuery
where cusname not like '%天海%' and cusname not like '%天龙%' and cusname not like '%意航%' and left(itemnumber,1) not in('A','F') and fstatus<>'0'  --只取审核的
and 
Year(Fdate) >= 2026
and (fdeptname = '技术中心销售部' or fdeptname = '技术中心管理(TLTC)' or fdeptname = '研发部-技术C')
and FDate  between '2026-04-1' and '2026-04-30'
--group by FDate

--技术中心 每月数据查询、调整
select '技术中心' dim_company,fdate, sum(fqty*Price*ExchangeRate) sales_amount
--UnitName,fpprice,ddprice,jgbprice,fbillno,FRelateInvoiceID,FOrderEntryID,FOrderInterID,aprice,
--Fdate,cusnumber,cusname,cbdj,cbje,ftype,itemnumber,itemname,itemmodel,fqty,fstatus,fetryid,
--Price,BB,ExchangeRate,xsyfname,'技术中心' dim_company
from LD_V_OutTotalQuery
where cusname not like '%天海%' and cusname not like '%天龙%' and cusname not like '%意航%' and cusname not like '%个体%' and cusname not like '%tianlong%'
and left(itemnumber,1) not in('A','F') and fstatus<>'0' and  --只取审核的
Year(Fdate) >= 2026
--and fdeptname like '%技术中心销售部%' --技术中心的
and (fdeptname = '技术中心销售部' or fdeptname = '技术中心管理(TLTC)' or fdeptname = '研发部-技术C')
--and (fdeptname = '技术中心销售部' )
and FDate between '2026-10-1' and '2026-10-31'
group by  cube(fdate)



--select distinct fdeptname from(
select fqty*Price*ExchangeRate sales_amount, a.* from LD_V_OutTotalQuery a
where zrzx='tltc' and (fdeptname like '%技术中心%' or fdeptname like '%研发部-技术C%')and 
FDate between '2026-1-1' and '2026-10-31'and  cusname not like '%天海%' and cusname not like '%天龙%' and cusname not like '%意航%' and left(itemnumber,1) not in('A','F') and fstatus<>'0'

--)t
order by fdate

----在ads里 改日销售金额 在fact_sales_amount_byday日销售金额
--具体的etl:自助ETL\企业运营数据分析\ADS_ETL\看板数据\销售指标数据_增量\日销售金额
--即：ODS_LD_V_OutTotalQuery->fact_sales_amount_byday

select dim_company,Fdate,sum(fqty*Price*ExchangeRate) sales_amount from ods.dbo.ODS_LD_V_OutTotalQuery
where  dim_company='技术中心' and fdate between '2026-10-01' and '2026-10-31'
group by dim_company,Fdate

select  *  from 
ODS_LD_V_OutTotalQuery
where dim_company ='技术中心'
and FDate between '2026-1-1' and '2026-10-31'
order by fdate

ODS_LD_V_OutTotalQuery

select * from fact_sales_amount_byday
where dim_date like '2026-10%'
order by dim_date

select * from fact_sales_amount_byday
where dim_date between '2026-01-01' and '2026-10-31'
order by dim_date


----在ads里 改月销售金额 和 今年销售收入 都在 fact_company_sales_amount公司销售金额表里
--具体的etl:自助ETL\企业运营数据分析\ADS_ETL\看板数据\销售指标数据_增量\公司销售金额表
--即：ODS_LD_V_OutTotalQuery->fact_company_sales_amount

select * from fact_company_sales_amount

select * from ads.dbo.fact_company_sales_amount
where dim_date between 202601 and 202610 and dim_company='技术中心'
  

select dim_company,fyear,sum(sales_amount) budget_amount,sum(sales_amount) sales_amount from(
select dim_company ,cusname,substring(cast(fdate as varchar),7,4)+substring(cast(fdate as varchar),1,2) fyear,sum(fqty*Price*ExchangeRate) as sales_amount  
from ODS_LD_V_OutTotalQuery
group by dim_company,cusname,substring(cast(fdate as varchar),7,4)+substring(cast(fdate as varchar),1,2)
union all --并上泰国天龙
select * from(
select dim_company,custname,left(replace(convert(varchar(10),Fdate,120),'-',''),6) fyear,
FRMBamount sales_amount
from ODS_LD_V_OutTotalQuery_TL
where dim_company='泰国天龙' 
)t
) a
----where left(fyear,4)=2025
--where fyear = year(GETDATE()-1)*100+month(GETDATE()-1)  --当前年月
where fyear between 202601 and 202610
and dim_company ='技术中心'
group by dim_company,fyear
order by dim_company,fyear







