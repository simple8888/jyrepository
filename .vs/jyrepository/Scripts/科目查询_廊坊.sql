
select FNumber,FName,FFullName  from t_Account
where FNumber like '%4103%'


select FNumber,FName,FFullName from t_Account
where FFullName like '%研发%'


select FNumber,FName,FFullName  from t_Account
where FNumber between '6711' and '6901'
order by FNumber


select * from vw_CnAccountEntry


select * from t_CashFlowBal


select * from cn_xjrjz


select * from cn_lsz_lcye


select DB_ID()


select FNumber,FFullName from t_Account
where FFullName like'%集团费用%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'5001%'  --生产成本_直接人工
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'5101%'  --制造费用
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'5101.02.11.01%'  --制造费用_固定制造费用_租赁费_房租
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'5101.02.01%'  --制造费用_固定制造费用_折旧费
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'5101.02.12%'  --制造费用_固定制造费用_其他
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%外%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6602%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%主营业务成本%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6601%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6401%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%税金%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6405%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%其他收益%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'%6703%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%财务费用%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6603%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%信用减值损失%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6610%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%资产处置收益%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6702%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%研发费用%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6602.35%'
order by FNumber


select FNumber,FName,FFullName from t_Account
where fnumber like'6605%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'2211.01%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%应付账款%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%应付%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'2241%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%其他业务%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%营业外%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%应收账款%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1122%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%其他应收%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1133%'   --不是这个
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%预收%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2205%'  
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%收入%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%原材料%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%6001%'   --主营业务收入
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2202%'   --应付账款
order by FNumber


select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6001' and '6301' and len(FNumber)=4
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
where FNumber between '6702' and '6703' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6401' and '6701' and len(FNumber)=4
union all
select FNumber,FFullName,len(FNumber) fnumber4 from t_Account
where FNumber between '6711' and '6901' and len(FNumber)=4


select FNumber,FFullName from t_Account
where FFullName like '%其他业务%'   --主营业务收入
order by FNumber

--test
select FNumber,FFullName from t_Account
where FNumber like '%1122%'  and FDelete=0--应付账款
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like '%预收%' and FDelete=0  --主营业务收入
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%6605%'   --应付账款
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like '%坏账准备%'   --主营业务收入
order by FNumber


select FNumber,fname,FFullName from t_Account
where FNumber like '5101.02.28%'  
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%6602%'  
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like '%生产成本_直接人工_%'   
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like '%管理费用%'   
order by FNumber


--1231	其他应收款
--2241	其他应付款

--东莞扣除的科目，理论上其他公司也应该扣除相应的科目
-- 2202	应付账款 
-- 2241	其他应付款

--1123	预付账款  
--2121	应付账款  


----fn计算方法 存储在ods_ItemDetail_fn
select * from t_ItemDetail
where 1=0


----基础信息显示
select * from t_item
where FFullName like '%王志任%'

select * from t_ItemDetail

--资产负债表科目
select '江苏意航' dim_company,a.* from(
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
AND t_Balance.FCurrencyID = t_Currency.FCurrencyID and t_Balance.FDetailID= t_ItemDetail.FDetailID and t_ItemDetail.f3=t_Item.FItemID --and ( t_ItemDetail.${fn}<>0 or(t_ItemDetail.${fn}=0 and t_ItemDetail.FDetailID=0) ) --F1 客户核算项目内码
and t_Balance.FCurrencyID=0 and t_Balance.FEndBalance <>0 and t_Account.FNumber  like '1221%' --and t_Account.FNumber not like '2241%' 

)a
where fyear=2025 and fperiod=1


--测试用
select * from t_ItemDetailV  where fitemid=216 --  FDetailID =7   --1263
select FSQLTableName ,* from  t_ItemClass   where FItemClassID =1
select FName,FNumber,* from t_Department  --where fname='总经办' 
where FItemID =14273 or fname='总经办'

select * from t_ItemDetail
select * from t_Organization --where FItemID=216   --客户
where fname like '%畅%'

select * from t_Supplier   --供应商
where fname like '%畅%'

select FName,FNumber,* from t_item -- t_Department 
where fname like '%舒畅%'

select a.*,(select FName from t_Department  where FItemID =b.FItemID) DepName from t_VoucherEntry a left join t_ItemDetailV b on a.FDetailID=b.FDetailID



----链接服务器
select * from sys.servers

select * from whyhfz.LD_ERP_Service_WHYH.dbo.Cost_ZP_JXC


select * from t_Department


----廊坊天龙 销售数据

select *,'廊坊天龙' dim_company from LD_V_OutTotalQuery




select * from t_Account
where FNumber like '%1122%' and FDelete=0  --应付账款

