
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


--制造费用+直接人工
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


--管理费用
select FNumber,FFullName from t_Account
where FFullName like'%外%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6602%'
order by FNumber


--销售费用
select FNumber,FFullName from t_Account
where FFullName like'%主营业务成本%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6601%'
order by FNumber


--销售费用的运费   6401.04	主营业务成本_产品运费
select FNumber,FFullName from t_Account
where fnumber like'6401%'
order by FNumber


--税金及附加
select FNumber,FFullName from t_Account
where FFullName like'%税金%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6405%'
order by FNumber


--其他收益   取本期发生的 贷方
select FNumber,FFullName from t_Account
where FFullName like'%其他收益%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'%6703%'
order by FNumber


--财务费用
select FNumber,FFullName from t_Account
where FFullName like'%财务费用%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6603%'
order by FNumber


--信用减值损失
select FNumber,FFullName from t_Account
where FFullName like'%信用减值损失%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6610%'
order by FNumber


--资产处置收益
select FNumber,FFullName from t_Account
where FFullName like'%资产处置收益%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6702%'
order by FNumber


--研发费用
select FNumber,FFullName from t_Account
where FFullName like'%研发费用%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'6602.35%'
order by FNumber


--新研发费用 6605
select FNumber,FName,FFullName from t_Account
where fnumber like'6605%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'2211.01%'
order by FNumber


--应付账款
select FNumber,FFullName from t_Account
where FFullName like'%应付账款%'
order by FNumber


--其他应付款
select FNumber,FFullName from t_Account
where FFullName like'%应付%'
order by FNumber


select FNumber,FFullName from t_Account
where fnumber like'2241%'
order by FNumber


--其他业务收入 和 其他业务支出
select FNumber,FFullName from t_Account
where FFullName like'%其他业务%'
order by FNumber


--营业外利润
select FNumber,FFullName from t_Account
where FFullName like'%营业外%'
order by FNumber


--应收账款账龄
select FNumber,FFullName from t_Account
where FFullName like'%应收账款%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1122%'
order by FNumber


--其他应收款
select FNumber,FFullName from t_Account
where FFullName like'%其他应收%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1133%'   --不是这个
order by FNumber


--预收账款
select FNumber,FFullName from t_Account
where FFullName like'%预收%'
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2205%'  
order by FNumber


--每月利润
select FNumber,FFullName from t_Account
where FFullName like'%收入%'
order by FNumber


select FNumber,FFullName from t_Account
where FFullName like'%原材料%'
order by FNumber


--收入-客户
select FNumber,FFullName from t_Account
where FNumber like '%6001%'   --主营业务收入
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%2202%'   --应付账款
order by FNumber


----资产负债表  本年利润 包含 
--ACCT("6001:6301","SL","",0,0,0,"")+ACCT("6702:6703","SL","",0,0,0,"")-ACCT("6401:6701","SL","",0,0,0,"")-ACCT("6711:6901","SL","",0,0,0,"")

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


--union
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


----资产负债表  本年利润over

--现金
select FNumber,FFullName from t_Account
where FFullName like '%现金%'   --主营业务收入
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%6602%'   --应付账款
order by FNumber


--test
select FNumber,FFullName from t_Account
where FFullName like '%应收%'   
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1122%'   
order by FNumber


select FNumber,FFullName from t_Account
where FNumber like '%1133%'   
order by FNumber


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

