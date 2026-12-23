INSERT INTO a8mergetrade.THISMIDHGREGISTER (L_SERIAL_NO, L_REDEEM_DAYS, L_SETTLE_SPEED, VC_INTER_CODE, EN_REDEEM_INTEREST, EN_FEE, EN_FIRST_PRICE, EN_MATURE_PRICE, EN_NOW_INTEREST, VC_CONTRACT_NO, L_DATE, L_HG_DATE, L_FUND_ID, C_MARKET_NO, EN_DEAL_BALANCE, EN_FIRST_BOND_INTEREST, EN_MATURE_BOND_INTEREST, EN_GH_BALANCE, L_RIVAL_ID, VC_RIVALTRADER_ID, L_BASECOMBI_ID, L_REDEEM_LAWDATE, L_REDEEM_LIQUIDATE, L_SETTLE_DATE, VC_SEAT_ID, VC_STOCKHOLDER_ID, C_STOCK_TYPE, C_ENTRUST_DIRECTION, L_DEAL_AMOUNT, EN_DEAL_PRICE, L_ENTRUST_SERIAL_NO, C_REDEAL_FLAG, L_REDEAL_DATE, C_TRUSTEE, VC_SUMMARY, VC_DEAL_NO, C_STATUS, VC_SOURCE_NO, VC_UNIQUE_DEAL_SERIAL_NO, C_DISPUTE_RESOLUTIO, C_PLEDGED_REPLACE_TYPE, L_OPERATOR_NO, L_REPORT_TIME, C_FROZEN_FLAG)
select
    -- ====================== 【第一部分：完全匹配+NOT NULL/DEFAULT约束字段】 ======================
    h.CONTRACTNO                                            AS L_SERIAL_NO,                 -- 流水序号
    h.BB_DAYS                                               AS L_REDEEM_DAYS,               -- 回购天数
    h.CLEAR_SPD                                             AS L_SETTLE_SPEED,              -- 清算速度
    a8trd_qy_bak.FN_GET_O32_INTER_CODE(h.SCR_CODE,h.MKT_CODE) AS VC_INTER_CODE,               -- 证券代码
    TRUNCATE(h.BB_INTR, 2)                                   AS EN_REDEEM_INTEREST,  -- 回购利息  【转换说明：源 BB_INTR 为 decimal(16,4)，目标 NUMBER(16,2)，小数位不一致，按目标 2 位小数对齐（TRUNCATE）】
    h.TOTAL_FEE                                             AS EN_FEE,                      -- 回购费用
    h.FST_NETPRICE                                          AS EN_FIRST_PRICE,              -- 首次交易价格
    h.DUE_NETPRICE                                          AS EN_MATURE_PRICE,             -- 到期交易价格
    TRUNCATE(h.BB_INTR, 2)                                   AS EN_NOW_INTEREST,  -- 当前已计利息  【转换说明：源 BB_INTR 为 decimal(16,4)，目标 NUMBER(16,2)，小数位不一致，按目标 2 位小数对齐（TRUNCATE）】
    h.CONTRACTNO                              AS VC_CONTRACT_NO,              -- 合同序号
    coalesce(h.BUSIDATE, 0)                                 AS L_DATE,                      -- 日期
    coalesce(h.BUSIDATE, 0)                                 AS L_HG_DATE,                   -- 回购日期
    coalesce(h.PRODUCT_ID, 0)                               AS L_FUND_ID,                   -- 基金序号
    a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890000', H.MKT_CODE)               AS C_MARKET_NO,                 -- 市场编号
    TRUNCATE(COALESCE(hc.CONTRACT_AMT, 0), 2)                AS EN_DEAL_BALANCE,  -- 成交金额  【转换说明：源 CONTRACT_AMT 为 decimal(16,4)，目标 NUMBER(16,2)，小数位不一致，按目标 2 位小数对齐（TRUNCATE）】
    coalesce(h.FST_TOTAL_ACR_INTR, 0)                       AS EN_FIRST_BOND_INTEREST,      -- 首次交易百元债券利息
    coalesce(h.DUE_TOTAL_ACR_INTR, 0)                       AS EN_MATURE_BOND_INTEREST,     -- 到期应计百元债券利息
    coalesce(h.BB_DUE_CLEARAMT, 0)                          AS EN_GH_BALANCE,               -- 购回金额
    hc.RIVAL_ID                                                      AS L_RIVAL_ID,                  -- 交易对手
    SUBSTR(h.RIVAL_TRADER, 1, 32)                            AS VC_RIVALTRADER_ID,  -- 对手交易员ID  【转换说明：源 RIVAL_TRADER 为 varchar(128)，目标 VARCHAR2(32)，超长截断为 32 位（SUBSTR）】
    hc.COMB_ID                                                       AS L_BASECOMBI_ID,              -- 投资组合序号
    hc.DUE_TRD_DATE            AS L_REDEEM_LAWDATE,            -- 法定购回日期
    CAST(DATE_FORMAT(DATE_ADD(CASE WHEN h.BUSIDATE REGEXP '^[0-9]{8}$' THEN STR_TO_DATE(h.BUSIDATE, '%Y%m%d') END, INTERVAL h.BB_DAYS DAY), '%Y%m%d') AS DECIMAL(8,0)) AS L_REDEEM_LIQUIDATE,  -- 实际购回日期  【转换说明：Oracle 的 TO_CHAR/TO_DATE/REGEXP_LIKE/日期相加改写为 MySQL 的 DATE_FORMAT/STR_TO_DATE/REGEXP/DATE_ADD，并将 'YYYYMMDD' 字符串转为数值以匹配 NUMBER(8,0)】
    CAST(DATE_FORMAT(DATE_ADD(CASE WHEN h.BUSIDATE REGEXP '^[0-9]{8}$' THEN STR_TO_DATE(h.BUSIDATE, '%Y%m%d') END, INTERVAL h.BB_DAYS DAY), '%Y%m%d') AS DECIMAL(8,0)) AS L_SETTLE_DATE,  -- 购回交割日期  【转换说明：Oracle 的 TO_CHAR/TO_DATE/REGEXP_LIKE/日期相加改写为 MySQL 的 DATE_FORMAT/STR_TO_DATE/REGEXP/DATE_ADD，并将 'YYYYMMDD' 字符串转为数值以匹配 NUMBER(8,0)】
    hoc.CTDN_SEAT                                            AS VC_SEAT_ID,                  -- 席位代码  [来源：H_OMS_CONTRACT.CTDN_SEAT]
    SUBSTR(hc.SECUID, 1, 30)                                 AS VC_STOCKHOLDER_ID,  -- 股东代码  【转换说明：源 SECUID 为 varchar(32)，目标 VARCHAR2(30)，超长截断为 30 位（SUBSTR）】
    CASE
        WHEN a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890000', H.MKT_CODE) = '5' THEN '8'
        WHEN a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890000', H.MKT_CODE) = '1' THEN '-'
        ELSE '' END                                         AS C_STOCK_TYPE,                -- 证券类别
    a8trd_qy_bak.F_GET_BS_FLAG_CVT(hc.BSFLAG)                    AS C_ENTRUST_DIRECTION,         -- 委托方向
    coalesce(h.CLEARAMT_INCL_FEE, 0) / 100                  AS L_DEAL_AMOUNT,               -- 成交数量
    h.BB_INTRRATE                                           AS EN_DEAL_PRICE,               -- 成交价格
    hoc.ORD_SNO                                             AS L_ENTRUST_SERIAL_NO,         -- 委托序号  [来源：H_OMS_CONTRACT.ORD_SNO]
    hoc.STATUS                                              AS C_REDEAL_FLAG,               -- 购回处理标志  [来源：H_OMS_CONTRACT.STATUS]
    hoc.DUE_TRD_DATE                                        AS L_REDEAL_DATE,               -- 购回处理日期  [来源：H_OMS_CONTRACT.DUE_TRD_DATE]
    hoc.REG_ORG                                             AS C_TRUSTEE,                   -- 托管机构  [来源：H_OMS_CONTRACT.REG_ORG]
    hoc.REMARK                                              AS VC_SUMMARY,                  -- 备注  [来源：H_OMS_CONTRACT.REMARK]
    hoc.MATCHSNO                                            AS VC_DEAL_NO,                  -- 成交编号  [来源：H_OMS_CONTRACT.MATCHSNO]
    hoc.STATUS                                              AS C_STATUS,                    -- 状态  [来源：H_OMS_CONTRACT.STATUS]
    hoc.SCHEME_ID                                           AS VC_SOURCE_NO,                -- 方案号  [来源：H_OMS_CONTRACT.SCHEME_ID]
    hoc.MATCH_CODE                                          AS VC_UNIQUE_DEAL_SERIAL_NO,    -- 对接外部成交序号  [来源：H_OMS_CONTRACT.MATCH_CODE]
    hbo.DISPUTE_SETTLEMENT_MTD                              AS C_DISPUTE_RESOLUTIO,         -- 争议解决方式  [来源：OMS_BANK_ORD.DISPUTE_SETTLEMENT_MTD]
    hbo.PLEDGE_REPLACE_TYPE                                 AS C_PLEDGED_REPLACE_TYPE,      -- 质押债券置换安排  [来源：OMS_BANK_ORD.PLEDGE_REPLACE_TYPE]
    COALESCE(CAST(h.SELF_TRADER AS DECIMAL(8,0)), 0)         AS L_OPERATOR_NO,  -- 交易员代码  【转换说明：源 SELF_TRADER 为 varchar(128)，目标 NUMBER(8,0) 为数值类型，先转数值并按目标长度/小数位截断，空值补 0】
    0                                                       AS L_REPORT_TIME,               -- 申报时间
    ''                                                      AS C_FROZEN_FLAG                -- 购回冻结标志
from a8his_qy.H_OMC_CONTRACT_BUYBACK h
left join a8his_qy.H_OMC_CONTRACT hc on hc.BUSIDATE = h.BUSIDATE and hc.CONTRACTNO = h.CONTRACTNO and hc.LAST_DATE = h.LAST_DATE
-- 下游实际使用字段来源：H_OMS_CONTRACT（合约历史表），按 BUSIDATE + CONTRACT_CODE 关联
-- 该表同一 (BUSIDATE, CONTRACT_CODE) 存在 BUSI_DATE 不同的重复快照行（其余字段一致），先按关联键去重，避免主表行放大
left join (
    select BUSIDATE, CONTRACT_CODE,
           max(CTDN_SEAT)   as CTDN_SEAT,
           max(ORD_SNO)     as ORD_SNO,
           max(ORD_DATE)    as ORD_DATE,
           max(STATUS)      as STATUS,
           max(DUE_TRD_DATE) as DUE_TRD_DATE,
           max(REG_ORG)     as REG_ORG,
           max(REMARK)      as REMARK,
           max(MATCHSNO)    as MATCHSNO,
           max(SCHEME_ID)   as SCHEME_ID,
           max(MATCH_CODE)  as MATCH_CODE
    from a8his_qy.H_OMS_CONTRACT
    group by BUSIDATE, CONTRACT_CODE
) hoc on hoc.BUSIDATE = h.BUSIDATE and hoc.CONTRACT_CODE = h.CONTRACTNO
-- C_DISPUTE_RESOLUTIO / C_PLEDGED_REPLACE_TYPE 来源：OMS_BANK_ORD（银行间报价单历史表），按 ORD_SNO + ORD_DATE 关联
left join a8his_qy.H_OMS_BANK_ORD hbo on hbo.BUSIDATE = hoc.BUSIDATE and hbo.ORD_SNO = hoc.ORD_SNO and hbo.ORD_DATE = hoc.ORD_DATE;