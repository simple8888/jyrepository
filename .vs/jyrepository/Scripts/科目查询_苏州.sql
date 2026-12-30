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

--苏州天龙 损益类科目 5101-5801
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '5101' and '5801' and len(FNumber)=4
order by FNumber

--5101-5301,5401-5701
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '5101' and '5301' and len(FNumber)=4
--order by FNumber
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '5401' and '5701' and len(FNumber)=4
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
where FFullName like '%其他收益%'   --主营业务收入
order by FNumber

--test
select FNumber '----FNumber----', FFullName 'FFullName------------------------' from t_Account
where FNumber like '%5401%' and FDelete=0  --应付账款
order by FNumber


select FNumber '----FNumber----', FFullName '------FFullName------------------'from t_Account
where FFullName like '%其他业务%'  and FDelete=0 --主营业务收入
order by FNumber


select FNumber '----FNumber----', FFullName 'FFullName------------------------' from t_Account
where FNumber like '%5401%' and FDelete=0  --应付账款
order by FNumber


select FNumber '----FNumber----', FFullName '------FFullName------------'from t_Account
where FFullName like '%待摊%'  and FDelete=0 --主营业务收入
order by FNumber

select FNumber,FFullName from t_Account
where FNumber like '%2171%'  --and FFullName like '%无形%' --应付账款
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like '%直接人工%'   --主营业务收入
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1322%'  
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2202%'  --and FFullName like '%务%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2801%'  --and FNumber <> '1405.01.08'
order by FNumber


--test
SELECT FNumber,FFullName from t_Account
where FFullName like '%应付%'   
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
where 1=0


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
where FFullName like '%王志任%'

select * from t_ItemDetail

--测试用
select * from t_ItemDetailV  where fitemid=216 --  FDetailID =7   --1263
select FSQLTableName ,* from  t_ItemClass   where FItemClassID =1
select FName,FNumber,* from t_Department  --where fname='总经办' 
where FItemID =14273 or fname='总经办'

select * from t_ItemDetail
select * from t_Organization where FItemID=216

select FName,FNumber,* from t_item -- t_Department 
where fname like '%总经办%'

select a.*,(select FName from t_Department  where FItemID =b.FItemID) DepName from t_VoucherEntry a left join t_ItemDetailV b on a.FDetailID=b.FDetailID

--责任中心
select * from t_Base_RespCenter

--苏州责任中心映射表
select * from t_item 
where fitemclassid=2

select '['+FNumber+']'+FFullName FWorkshopName from t_item 
where fitemclassid=2 and fnumber like '01%' and fdeleted=0
order by FNumber

select '['+FNumber+']'+FName FWorkshopName from t_item 
where fitemclassid=2 and fnumber like '01%' and fdeleted=0
order by FNumber

----链接服务器
select * from sys.servers

select * from whyhfz.LD_ERP_Service_WHYH.dbo.Cost_ZP_JXC


select * from t_Department




