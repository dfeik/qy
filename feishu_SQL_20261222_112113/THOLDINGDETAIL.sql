INSERT INTO a8mergetrade.THOLDINGDETAIL (
  L_DATE,
  L_DETAIL_ID,
  L_UNIT_ID,
  L_FUND_ID,
  L_BASECOMBI_ID,
  L_ASSET_ID,
  VC_STOCKHOLDER_ID,
  VC_BIND_SEAT,
  C_INVEST_TYPE,
  C_POSITION_FLAG,
  VC_INTER_CODE,
  L_HOLDING_AMOUNT,
  L_OPEN_DATE,
  L_OPEN_TIME,
  EN_OPEN_PRICE,
  L_OPEN_AMOUNT,
  EN_CLOSED_PROFIT,
  EN_TOTAL_FEE,
  EN_TODAY_CLOSED_PROFIT,
  VC_DEAL_NO,
  C_SPECIAL_FLAG,
  EN_BAILCOMB_AMOUNT,
  EN_FLOAT_PROFIT
) SELECT
  FV_FUTURE_HOLD_DTL.BUSI_DATE AS L_DATE, -- 业务日期                  业务日期
  ROW_NUMBER() OVER () AS L_DETAIL_ID, -- 同步序号                  明细序号  【转换说明：ROWNUM 为 Oracle 专有伪列，改写为 MySQL 窗口函数 ROW_NUMBER() OVER ()】
  COALESCE(CAST(a.OUT_ACCT AS DECIMAL (10, 0)), 0) AS L_UNIT_ID, -- 资产单元                  投资单元序号  【转换说明：源 OUT_ACCT 为 varchar(32)、目标 NUMBER(10,0)，先转数值并按目标长度与小数位截断；源可空、目标非空且无默认值，补默认值 0】
  COALESCE(CAST(c.OUT_ACCT AS DECIMAL (8, 0)), 0) AS L_FUND_ID, -- 核算单元                  基金序号  【转换说明：源 OUT_ACCT 为 varchar(32)、目标 NUMBER(8,0)，先转数值并按目标长度与小数位截断；源可空、目标非空且无默认值，补默认值 0】
  COALESCE(CAST(b.OUT_ACCT AS DECIMAL (10, 0)), 0) AS L_BASECOMBI_ID, -- 持仓单元                  投资组合序号  【转换说明：源 OUT_ACCT 为 varchar(32)、目标 NUMBER(10,0)，先转数值并按目标长度与小数位截断；源可空、目标非空且无默认值，补默认值 0】
  COALESCE(CAST(a.OUT_ACCT AS DECIMAL (8, 0)), 0) AS L_ASSET_ID, -- 资产单元                  资产单元序号  【转换说明：源 OUT_ACCT 为 varchar(32)、目标 NUMBER(8,0)，先转数值并按目标长度与小数位截断；源可空、目标非空且无默认值，补默认值 0】
  SUBSTR(FV_FUTURE_HOLD_DTL.STK_ACCT, 1, 30) AS VC_STOCKHOLDER_ID, -- 证券账号                  股东代码  【转换说明：源 STK_ACCT 为 varchar(32)，超过目标 VARCHAR2(30)，截断为 30 位】
  0 AS VC_BIND_SEAT, -- 托管席位
  '1' AS C_INVEST_TYPE, -- 投资类型
  SUBSTR(FV_FUTURE_HOLD_DTL.POSITION_DIRECTION, 1, 1) AS C_POSITION_FLAG, -- 持仓方向                  持仓多空标志  【转换说明：源 POSITION_DIRECTION 为 char(2)，超过目标 CHAR(1)，截断为 1 位】
 a8trd_qy_bak.F_GET_INTERCODE_BY_SCR_CODE (FV_FUTURE_HOLD_DTL.MARKET_CODE, FV_FUTURE_HOLD_DTL.SCR_CODE) AS VC_INTER_CODE, -- 证券内码                  合约代码
  TRUNCATE(FV_FUTURE_HOLD_DTL.POSITION_QTY, 2) AS L_HOLDING_AMOUNT, -- 持仓数量                  当前持仓数量  【转换说明：源 POSITION_QTY 为 decimal(18,4) 与目标 NUMBER(16,2) 小数位不一致，按目标精度截断（TRUNC）】
  FV_FUTURE_HOLD_DTL.MATCH_DATE AS L_OPEN_DATE, -- 成交日期                  开仓日期
  FV_FUTURE_HOLD_DTL.MATCH_TIME AS L_OPEN_TIME, -- 成交时间                  开仓时间
  TRUNCATE(FV_FUTURE_HOLD_DTL.MATCH_PRICE, 3) AS EN_OPEN_PRICE, -- 成交价格                  开仓价格  【转换说明：源 MATCH_PRICE 为 decimal(22,8) 与目标 NUMBER(18,3) 小数位不一致，按目标精度截断（TRUNC）】
  TRUNCATE(FV_FUTURE_HOLD_DTL.MATCH_QTY, 2) AS L_OPEN_AMOUNT, -- 成交数量                  开仓数量  【转换说明：源 MATCH_QTY 为 decimal(22,6) 与目标 NUMBER(16,2) 小数位不一致，按目标精度截断（TRUNC）】
  TRUNCATE(FV_FUTURE_HOLD_DTL.POSITION_PROFIT_ZBDC, 2) AS EN_CLOSED_PROFIT, -- 持仓盈亏逐笔对冲           结算和平仓收益  【转换说明：源 POSITION_PROFIT_ZBDC 为 decimal(18,4) 与目标 NUMBER(16,2) 小数位不一致，按目标精度截断（TRUNC）】
  TRUNCATE(FV_FUTURE_HOLD_DTL.OPEN_TOTAL_FEE, 2) AS EN_TOTAL_FEE, -- 开仓手续费                费用  【转换说明：源 OPEN_TOTAL_FEE 为 decimal(18,4) 与目标 NUMBER(16,2) 小数位不一致，按目标精度截断（TRUNC）】
  TRUNCATE(FV_FUTURE_HOLD_DTL.CLOSE_PROFIT_ZBDC, 2) AS EN_TODAY_CLOSED_PROFIT, -- 平仓盈亏逐笔对冲           当天平仓收益  【转换说明：源 CLOSE_PROFIT_ZBDC 为 decimal(18,4) 与目标 NUMBER(16,2) 小数位不一致，按目标精度截断（TRUNC）】
  FV_FUTURE_HOLD_DTL.MATCH_ID AS VC_DEAL_NO, -- 成交编号                  成交编号
  0 AS C_SPECIAL_FLAG, -- 特殊业务标识
  0 AS EN_BAILCOMB_AMOUNT, -- 保证金优惠已组合数量
  0 AS EN_FLOAT_PROFIT
FROM
  a8acc_qy.FV_FUTURE_HOLD_DTL FV_FUTURE_HOLD_DTL
  LEFT JOIN a8acc_qy.FV_ACCOUNT_LINK c ON FV_FUTURE_HOLD_DTL.ACCTING_UNIT = c.INNER_ACCT
  AND c.ACCT_LINK_TYPE = '1'
  LEFT JOIN a8acc_qy.FV_ACCOUNT_LINK a ON FV_FUTURE_HOLD_DTL.ASSET_UNIT = a.INNER_ACCT
  AND a.ACCT_LINK_TYPE = '2'
  LEFT JOIN a8acc_qy.FV_ACCOUNT_LINK b ON FV_FUTURE_HOLD_DTL.HOLD_UNIT = b.INNER_ACCT
  AND b.ACCT_LINK_TYPE = '3';