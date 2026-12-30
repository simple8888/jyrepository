select * from t_TableDescription where FDescription like '%受托%'
select * from t_TableDescription where FDescription like '%存货%'
select * from t_TableDescription where FTableName like '%ICSTJGBill%' --受托加工单据表
select * from t_TableDescription where FTableName like '%ICSTJGBillEntry%' --受托加工单据分录表                                                                 %'
select * from t_TableDescription where FTableName like '%ICInventory%'--存货表
select * from t_TableDescription where FTableName like '%ICClientVer%'  --查不到
select * from t_TableDescription where FTableName like '%verify%'  --查不到
select * from t_TableDescription where FDescription like '%核销%'  --查不到
select * from t_TableDescription where FTableName like '%POInventory%' --代管库存表
select * from t_TableDescription where FDescription like '%bom%'
select * from t_TableDescription where FTableName like '%ICItem%' --物料表
select * from t_TableDescription where FTableName='icstockbill' --出入库单据表
select * from t_TableDescription where FTableName='icstockbillentry' --出入库单据分录表
select * from t_TableDescription where FTableName like '%t_department%' --部门表
select * from t_TableDescription where FDescription like '%ictransactiontype%' --查不到
select * from t_TableDescription where FTableName like '%POInvBal%' --代管余额表
select * from t_TableDescription where FTableName like '%ICInvInitial%' --存货初始数据表
select * from t_TableDescription where FTableName like '%ICInvBal%' --库房存货余额表  受托产品期初数据 用这个表
select * from t_TableDescription where FTableName like '%ICBal%' --存货余额表
select * from t_TableDescription where FTableName like '%t_Organization%' --客户表
select * from t_TableDescription where FTableName like '%t_Stock%' --仓库表
select * from t_TableDescription where FTableName like 'icmo' --重复生产计划单
select * from t_TableDescription where FTableName like '%t_Account%' --科目表
select * from t_TableDescription where FTableName like '%t_item%' --基础资料主表
select * from t_TableDescription where FTableName like '%t_ItemDetail%' --核算项目使用详情横表 
select * from t_TableDescription where FTableName like '%t_Voucher%' --凭证表 t_Voucher  
select * from t_TableDescription where FTableName like '%t_SystemProfile%' --系统参数表 t_SystemProfile
select * from t_TableDescription where FTableName like '%t_balance%' --科目余额表 t_Balance                                                                       
select * from t_TableDescription where FTableName like '%t_ItemDetail%' --核算项目使用详情横表 t_ItemDetail   
select * from t_TableDescription where FTableName like '%t_VoucherEntry%' --凭证分录表 t_VoucherEntry
select * from t_TableDescription where FDescription like '%销售%' --凭证分录表 t_VoucherEntry
select * from t_TableDescription where FTableName like '%t_Item%' --基础资料主表 t_Item                                                                                                                                             
select * from t_TableDescription where FTableName like '%Profit%' --损益科目本年实际发生额 t_ProfitAndLoss                                                                                                                                             
select * from t_TableDescription where FTableName like '%t_rp_checkdetail%' --核销明细 t_Rp_CheckDetail   
select * from t_TableDescription where FTableName like '%t_rp_contact%' --应收、应付往来表 t_rp_contact   
select * from t_TableDescription where FTableName like '%t_RP_plan_AR%' --收款计划 t_RP_plan_AR   
select * from t_TableDescription where FTableName like '%t_rp_newreceivebill%' --应收收款单 t_rp_newreceivebill
select * from t_TableDescription where FTableName like '%t_rp_checkdetail%' --核销明细 t_rp_checkdetail 
select * from t_TableDescription where FTableName like '%t_rp_adjustRate%' --调汇记录表 t_rp_adjustRate  
select * from t_TableDescription where FTableName like '%t_rp_newcheckinfo%' --核销日志 t_rp_newcheckinfo   
select * from t_TableDescription where FTableName like '%t_WorkCenter%' --工作中心 t_WorkCenter   
select * from t_TableDescription where FTableName like '%supplier%' --供应商表 t_Supplier
select * from t_TableDescription where FTableName like '%unit%' --计量单位表 t_MeasureUnit 
select * from t_TableDescription where FTableName like '%currency%' --币别表 t_Currency 
select * from t_TableDescription where FTableName like '%t_ItemDetailV%' --核算项目使用详情纵表 t_ItemDetailV 
select * from t_TableDescription where FTableName like '%t_CashFlowBal%' --现金流量数据表  t_CashFlowBal
select * from t_TableDescription where FTableName like '%t_VoucherAdjust%' --调整凭证表  t_VoucherAdjust
select * from t_TableDescription where FTableName like '%t_SystemProfile%' --系统参数表  t_SystemProfile
select * from t_TableDescription where FTableName like '%itemclass%' --基础资料类别表  t_ItemClass                                                                     
select * from t_TableDescription where FDescription like '%类型%' --基础资料类别表  t_ItemClass   
select * from ICTransactionType  --单据类型表
select * from t_TableDescription where FTableName like '%ICBal%' --存货余额表  ICBal 
select * from t_TableDescription where FTableName like '%t_rp_checkdetail%' --核销明细  t_rp_checkdetail   
select * from t_TableDescription where FTableName like '%t_RP_plan_AR%' --收款计划  t_RP_Plan_Ar                                                                       
select * from t_TableDescription where FTableName like '%t_rp_contact%' --应收、应付往来表  t_RP_Contact   
select * from t_TableDescription where FDescription like '%信用%' --基础资料类别表  t_ItemClass   
select * from t_TableDescription where FTableName like '%t_PayColCondition%' --收/付款条件  t_PayColCondition 
select * from t_TableDescription where FTableName like '%t_PayColConditionEntry%' --收/付款条件属性  t_PayColConditionEntry 
select * from t_TableDescription where FTableName like '%PPBOMEntry%' --生产投料单分录  PPBOMEntry                                                                       
select * from t_TableDescription where FTableName like '%t_ItemDetailV%' --核算项目使用详情纵表 t_ItemDetailV                                                                                                                                          
select * from t_TableDescription where FTableName like '%cn_xjrjz%' --现金日记账                                                                                                                                                                                                                                                      
select * from t_TableDescription where FTableName like '%cn_yhrjz%' --银行日记账                                                                                                                                                                                                    
select * from t_TableDescription where FTableName like '%t_resource%' --资源表 t_resource

--
select * from t_TableDescription where FTableName like '%Message%' -- t_SubMessage 辅助资料表 系统公用的说明信息                                                                   
select * from t_TableDescription where FTableName like '%t_icitembase%' -- t_icitembase





----字段描述
select * from T_BAS_IMPORTFIELDDESCRIPTION


----表描述
select * from T_BAS_IMPORTTABLEDESCRIPTION
where FTABLENAME like '%account%'


select FAccountID from t_Account


select * from 


                                                                                                                                                                                                  

ICSTJGBill

select * from ICTransactionType
where FType=20002


select * from ICCreditObject     

select * from t_PayColConditionEntry                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             

                                                     
             select * from t_BaseManageType  
			 select * from t_BaseManageTypeEntry  
			 select * from ICBillType                                                                      
             select * from t_BaseBondedManageType   
			 select * from ICBal
           					  						                                

--icstjgbill 受托加工单据表
--ICSTJGBillentry 受托加工单据分录表
select * from t_FieldDescription where FTableID=210010 --POInvBal  代管余额表  受托材料期初库存表
select * from t_FieldDescription where FTableID=210004 --ICInventory 存货表
select * from t_FieldDescription where FTableID=210033 --ICSTJGBill  受托加工单据表
select * from t_FieldDescription where FTableID=210034 --ICSTJGBillEntry  受托加工单据分录表
select * from t_FieldDescription where FTableID=210011 --POInventory  代管库存表
select * from t_FieldDescription where FTableID=250000 --ICBOM   BOM表
select * from t_FieldDescription where FTableID=250001 --ICBOMCHILD   BOM分录表                                                                                                                                              
select * from t_FieldDescription where FTableID=17     --t_ICItem 物料表
select * from t_FieldDescription where FTableID=210008 --icstockbill --出入库单据表
select * from t_FieldDescription where FTableID=210009 --icstockbillentry --出入库单据分录表
select * from t_FieldDescription where FTableID=20 --t_department --部门表
select * from t_FieldDescription where FTableID=210005 --ICInvInitial --存货初始数据表 期初数据不是这个表
select * from t_FieldDescription where FTableID=210003 --ICInvBal --库房存货余额表(和下表的期初数据相等) 用这个表
select * from t_FieldDescription where FTableID=210001 --ICBal --存货余额表(和上表的期初数据相等)
select * from t_FieldDescription where FTableID=49 --t_Organization  --客户表
select * from t_FieldDescription where FTableID=9 --t_Stock  --仓库表
select * from t_FieldDescription where FTableID=1430004 --icmo --重复生产计划单
select * from t_FieldDescription where FTableID=470000 --ICMO --生产任务单
select * from t_FieldDescription where FTableID=10004 --t_Balance 科目余额表                                                                     
select * from t_FieldDescription where FTableID=59 --t_item 基础资料主表                                                                      
select * from t_FieldDescription where FTableID=10033 --t_ItemDetail 核算项目使用详情横表                                                                      
select * from t_FieldDescription where FTableID=2 --t_Voucher  凭证表                                                                 
select * from t_FieldDescription where FTableID=5 --t_SystemProfile  系统参数表                                                                 
select * from t_FieldDescription where FTableID=22 --t_Account 科目表                                                                
select * from t_FieldDescription where FTableID=10033 --t_ItemDetail  核算项目使用详情横表                                                         
select * from t_FieldDescription where FTableID=10068 --凭证分录表 t_VoucherEntry 
select * from t_FieldDescription where FTableID=1 --凭证分录表 t_VoucherEntry 
select * from t_FieldDescription where FTableID=10023 --凭证分录表 t_VoucherEntryTemplate(模式凭证分录表)                                                           
select * from t_FieldDescription where FTableID=59 --基础资料主表 t_Item 
select * from t_FieldDescription where FTableID=10018 --损益科目本年实际发生额 t_ProfitAndLoss
select * from t_FieldDescription where FTableID=50009 --核销明细 t_Rp_CheckDetail 
select * from t_FieldDescription where FTableID=50011 --应收、应付往来表 t_rp_contact 
select * from t_FieldDescription where FTableID=50038 --收款计划 t_RP_plan_AR 
select * from t_FieldDescription where FTableID=50015 --应收收款单 t_rp_newreceivebill 
select * from t_FieldDescription where FTableID=50009  --核销明细 t_rp_checkdetail 
select * from t_FieldDescription where FTableID=60033  --调汇记录表 t_rp_adjustRate 
select * from t_FieldDescription where FTableID=50014  --核销日志 t_rp_newcheckinfo 
select * from t_FieldDescription where FTableID=250017  --工作中心 t_WorkCenter    
select * from t_FieldDescription where FTableID=21  --币别表 t_Currency 
select * from t_FieldDescription where FTableID=10012  --核算项目使用详情纵表 t_ItemDetailV 
select * from t_FieldDescription where FTableID=10037  --现金流量数据表 t_CashFlowBal 
select * from t_FieldDescription where FTableID=10029  --现金流量数据表 t_CashFlowBal 
select * from t_FieldDescription where FTableID=10067  --调整凭证表 t_VoucherAdjust                                                                  
select * from t_FieldDescription where FTableID=5  --系统参数表 t_SystemProfile                                                                                                                                   
select * from t_FieldDescription where FTableID=16  --基础资料类别表 t_ItemClass                                                                                                                                                                                                        
select * from t_FieldDescription where FTableID=210001  --存货余额表 ICBal                                                                                                                                                                                                        
select * from t_FieldDescription where FTableID=60010  --核销明细  t_rp_checkdetail
select * from t_FieldDescription where FTableID=50009  --核销明细  t_rp_checkdetail
select * from t_FieldDescription where FTableID=50038  --收款计划  t_RP_Plan_Ar
select * from t_FieldDescription where FTableID=60012  --应收、应付往来表  t_RP_Contact
select * from t_FieldDescription where FTableID=230029  --信用管理对象主表  ICCreditObject    
select * from t_FieldDescription where FTableID=280019  --收/付款条件  t_PayColCondition 
select * from t_FieldDescription where FTableID=280020  --收/付款条件属性  t_PayColConditionEntry 
select * from t_FieldDescription where FTableID=1430008  --生产投料单分录  PPBOMEntry
select * from t_FieldDescription where FTableID=10012  --核算项目使用详情纵表  t_ItemDetailV



select * from t_FieldDescription where FTableID=8





select sum(FBegQty) from icinvbal where FItemID=57588 and FYear=2024 and FPeriod=3
select sum(FBegQty) from icbal where FItemID=57588 and FYear=2024 and FPeriod=3                                                                    


--FBillNo 单据编号                                                                         
select * from ICSTJGBill where fbillno='STJG24038664'
select * from ICSTJGBillEntry where FItemID=108790

select sum(FQty) 本月受托入库 from ICSTJGBillEntry where FItemID=108790
and FInterID in(select FInterID from ICSTJGBill where FDate between '2022-09-13' and '2022-09-13')

select * from ICClientVer where FSInterID=108790

select * from v_LD_BOM1 where zfnumber='AH.ZZAN0010000'
select * from v_LD_BOM2 where zfnumber='AH.ZZAN0010000'
select * from v_LD_BOM3 where zfnumber='AH.ZZAN0010000'
select * from v_LD_BOM4 where zfnumber='AH.ZZAN0010000'


select * from ICStockBillEntry where FItemID=108332
select * from ICStockBill where FInterID in (select FInterID from ICStockBillEntry where FItemID=108332)



select FItemID,sum(fqty) 月末库存材料  from POInventory
where FItemID=108790
group by FItemID



select * from ICInventory where FItemID='108495'


select * from ICBOM
select * from icbomchild where FItemID=108790

select * from t_ICItem where FNumber='DD.T2201410301'

exec sp_help ICInventory

select * from ICClientVer                                                                
