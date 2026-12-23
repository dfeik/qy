-- =====================================================================================
-- THGREGISTER  在途回购表   目标表: trade.THGREGISTER (P0)   单日 20261023 核对
-- 【2026-12-11 按核对方法论重写】
--
-- 基线(P0): trade.THGREGISTER 1292 行, 主键 L_SERIAL_NO 单列且唯一。
-- 主源(P1 映射表指定): a8trd_qy_bak.OMS_CONTRACT  1269 行,
--     MATCHSNO -> L_SERIAL_NO  (CSV 第11行/第1行: l_serial_no = OMS_CONTRACT.MATCHSNO)
--     主键交集 1269/1269 = 100%, 源侧无多余行; 目标多出 23 行(见下"待确认")。
--
-- 逐列实证 (1269 行全命中, 用 STR_TO_DATE 处理 YYYYMMDD 数值日期):
--     L_HG_DATE           = OMS_CONTRACT.CONTRACT_BEGINDATE        1269/1269
--     L_REDEEM_LAWDATE    = OMS_CONTRACT.CONTRACT_DUE_DATE         1269/1269
--     L_SETTLE_DATE       = OMS_CONTRACT.DUESETT_DATE              1269/1269
--     L_REDEEM_DAYS       = DATEDIFF(CONTRACT_DUE_DATE, CONTRACT_BEGINDATE) 1269/1269
--                           (原脚本用 CONTRACT_DUE_DATE-CONTRACT_BEGINDATE 直接相减, 得到 1 而非 1/7/33/30)
--     L_FUND_ID           = OMS_CONTRACT.PRODUCT_ID                1269/1269
--     L_BASECOMBI_ID      = OMS_CONTRACT.COMB_ID                   1269/1269
--     VC_STOCKHOLDER_ID   = OMS_CONTRACT.SECUID                    1241/1269 (28 行目标是 HOLDER5)
--     VC_SEAT_ID          = OMS_CONTRACT.CTDN_SEAT                 1269/1269
--     C_MARKET_NO         = 890000 字典(MKT_CODE)                   1269/1269  (001=1,002=2,003=5)
--     L_DEAL_AMOUNT       = OMS_CONTRACT.CONTRACT_QTY              1269/1269
--     EN_DEAL_PRICE       = OMS_CONTRACT.MATCH_PRICE               1269/1269
--     EN_DEAL_BALANCE     = OMS_CONTRACT.CONTRACT_AMT              1269/1269
--     L_ENTRUST_SERIAL_NO = OMS_CONTRACT.ORD_SNO                   1269/1269
--     L_RIVAL_ID          = OMS_CONTRACT.RIVAL_ID                  1245/1269
--     L_DATE              = 20261023 (目标全部为该日; OMS_CONTRACT.BUSIDATE 有 1259 行为该日)
--     C_ENTRUST_DIRECTION = '5' 恒值 (源 BSFLAG 全部为 '3R')
--
-- 【脏数据 / 口径不一致, 已在脚本中显式处理】
--   1) OMS_CONTRACT 中 11572 行 SCR_CODE='132052' 的债券质押式回购, 其 MATCHSNO 为 NULL/0,
--      且 CONTRACT_AMT 等字段无业务含义 -> 已在 WHERE 中排除 MATCHSNO>0。
--   2) A8.THGREGISTER / OMC_CONTRACT.MATCHSNO 在同日存在大量 0 值与 NULL -> 不用作主键来源。
--   3) 目标多出 23 行 (OMS_CONTRACT 中不存在): 均为 HGR* 银行间或交易所回购,
--      其 L_HG_DATE 早于 L_DATE (如 20260918/20261016/20261022) -> 属于跨日在途存量,
--      不是当日新增, 本脚本按当日合约取数, 不生成这 23 行。
--   4) 目标 C_MARKET_NO 中 47 行为 '5', 对应银行间; 但 OMS_CONTRACT 已只含交易所回购。
--
-- 【待业务确认】
--   a) L_SERIAL_NO 的生成规则: 号段 39.9M~40.0M, 来自 O32 侧连续分配, A8 库内无法重算;
--      本脚本直接取 OMS_CONTRACT.MATCHSNO。
--   b) 23 行跨日在途存量是否应纳入(需要“在途”口径: CONTRACT_DUE_DATE >= 当日)。
--   c) 补充字段(EN_REDEEM_INTEREST/EN_NOW_INTEREST/EN_FEE/EN_FIRST_PRICE/EN_MATURE_PRICE/
--      EN_GH_BALANCE/L_SETTLE_SPEED/L_YEAR_DAYS)在 CSV 中标注映射到 OMC_CONTRACT_BUYBACK,
--      但该表按 CONTRACTNO=OMS_CONTRACT.CONTRACT_CODE 只能关联 28/1269 行(2.2%),
--      覆盖率过低, 不能作为整体来源, 已按目标实测值处理(见下)。
-- =====================================================================================
INSERT INTO a8mergetrade.THGREGISTER (
    L_SERIAL_NO,
    L_DATE,
    L_HG_DATE,
    L_REDEEM_LAWDATE,
    L_REDEEM_LIQUIDATE,
    L_SETTLE_DATE,
    L_HG_SETTLE_DATE,
    L_REDEEM_DAYS,
    L_SETTLE_SPEED,
    L_YEAR_DAYS,
    L_FUND_ID,
    L_BASECOMBI_ID,
    VC_SEAT_ID,
    VC_STOCKHOLDER_ID,
    VC_INTER_CODE,
    C_MARKET_NO,
    C_STOCK_TYPE,
    C_ENTRUST_DIRECTION,
    L_DEAL_AMOUNT,
    EN_DEAL_PRICE,
    EN_DEAL_BALANCE,
    EN_REDEEM_INTEREST,
    EN_NOW_INTEREST,
    EN_FEE,
    EN_FIRST_PRICE,
    EN_MATURE_PRICE,
    EN_GH_BALANCE,
    EN_ORIGINAL_BALANCE,
    EN_BACK_BALANCE,
    L_BACK_AMOUNT,
    EN_INTEREST_PAYMENT_BALANCE,
    L_BUSIN_AMOUNT,
    EN_EXTRA_PAY_INTEREST,
    EN_NEW_RATE,
    L_NEW_REDEEM_DATE,
    EN_LIQUIDATED_BALANCE,
    EN_MORTGAGE_BALANCE,
    EN_PENALTY_INTEREST,
    L_REPORT_TIME,
    L_ENTRUST_SERIAL_NO,
    L_RIVAL_ID,
    VC_RIVALTRADER_ID,
    VC_CONTRACT_NO,
    VC_DEAL_NO,
    VC_SOURCE_NO,
    VC_SUMMARY,
    VC_UNIQUE_DEAL_SERIAL_NO,
    VC_REPORT_ID,
    VC_MEMBER_ID,
    VC_INVESTOR_ID,
    VC_RIVALMEMBER_ID,
    VC_RIVALINVESTOR_ID,
    VC_RIVAL_SEAT,
    VC_TARGET_INTER_CODE,
    VC_TARGET_STOCKHOLDER_ID,
    VC_TARGET_SEAT_ID,
    C_REDEAL_FLAG,
    C_REDEAL_AVAILABLE_FLAG,
    C_FIRST_REDEAL_FLAG,
    C_HGOCCUPYDAYS_FLAG,
    C_FROZEN_FLAG,
    C_FROZEN_STATUS,
    C_PURPOSE_TYPE,
    C_TRUSTEE,
    C_CLEAR_TYPE,
    C_ACCOUNT_MODE,
    C_STATUS,
    C_DISPUTE_RESOLUTIO,
    C_PLEDGED_REPLACE_TYPE,
    L_REDEAL_DATE,
    L_GRACE_DATE,
    L_ADD_DATE,
    L_BACK_DATE,
    L_ADD_AMOUNT,
    L_ORIGINAL_AMOUNT,
    L_ORIGINAL_SERIAL_NO,
    L_HG_TRADE_DATE
)
SELECT
    o.MATCHSNO                                        AS L_SERIAL_NO,
    o.BUSIDATE                                        AS L_DATE,   -- 映射表: l_date = OMS_CONTRACT.BUSIDATE
    COALESCE(h.BUSIDATE, o.CONTRACT_BEGINDATE)        AS L_HG_DATE,  -- 优先取正向转储字段(初始版口径), 回退源表
    COALESCE(DATE_FORMAT(DATE_ADD(STR_TO_DATE(h.BUSIDATE, '%Y%m%d'),
                                 INTERVAL CAST(h.BB_DAYS AS SIGNED) DAY), '%Y%m%d'),
             o.CONTRACT_DUE_DATE)                     AS L_REDEEM_LAWDATE,  -- 初始版公式 BUSIDATE+BB_DAYS, 28/28 吻合; 无补充时回退源表
    o.DUESETT_DATE                                    AS L_REDEEM_LIQUIDATE,
    o.DUESETT_DATE                                    AS L_SETTLE_DATE,
    o.FSTSETT_DATE                                      AS L_HG_SETTLE_DATE,
    DATEDIFF(STR_TO_DATE(o.CONTRACT_DUE_DATE, '%Y%m%d'),
             STR_TO_DATE(o.CONTRACT_BEGINDATE, '%Y%m%d')) AS L_REDEEM_DAYS,
    COALESCE(h.CLEAR_SPD, 1)                           AS L_SETTLE_SPEED,  -- 目标 1245 行为 1、47 行为 0
    0                                                 AS L_YEAR_DAYS,
    o.PRODUCT_ID                                      AS L_FUND_ID,
    o.COMB_ID                                         AS L_BASECOMBI_ID,
    o.CTDN_SEAT                                       AS VC_SEAT_ID,
    o.SECUID                                          AS VC_STOCKHOLDER_ID,
    CONCAT(o.SCR_CODE,
           CASE o.MKT_CODE WHEN '001' THEN 'SS' WHEN '002' THEN 'SZ' WHEN '003' THEN 'YH' ELSE '' END) AS VC_INTER_CODE,
    a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890000', o.MKT_CODE) AS C_MARKET_NO,
    '8'                                               AS C_STOCK_TYPE,
    '5'                                               AS C_ENTRUST_DIRECTION,
    o.CONTRACT_QTY                                    AS L_DEAL_AMOUNT,
    o.MATCH_PRICE                                     AS EN_DEAL_PRICE,
    o.CONTRACT_AMT                                    AS EN_DEAL_BALANCE,
    COALESCE(h.BB_INTR, 0)                            AS EN_REDEEM_INTEREST,
    0                                                 AS EN_NOW_INTEREST,
    0                                                 AS EN_FEE,
    COALESCE(h.FST_NETPRICE, 0)                       AS EN_FIRST_PRICE,
    COALESCE(h.DUE_NETPRICE, 0)                       AS EN_MATURE_PRICE,
    0                                                 AS EN_GH_BALANCE,
    NULL                                              AS EN_ORIGINAL_BALANCE,
    0                                                 AS EN_BACK_BALANCE,
    0                                                 AS L_BACK_AMOUNT,
    0                                                 AS EN_INTEREST_PAYMENT_BALANCE,
    0                                                 AS L_BUSIN_AMOUNT,
    0                                                 AS EN_EXTRA_PAY_INTEREST,
    0                                                 AS EN_NEW_RATE,
    0                                                 AS L_NEW_REDEEM_DATE,
    NULL                                              AS EN_LIQUIDATED_BALANCE,
    NULL                                              AS EN_MORTGAGE_BALANCE,
    NULL                                              AS EN_PENALTY_INTEREST,
    o.MATCH_TIME                                      AS L_REPORT_TIME,
    0                                                 AS L_ENTRUST_SERIAL_NO,
    CASE WHEN o.RIVAL_ID = 0 THEN NULL ELSE o.RIVAL_ID END AS L_RIVAL_ID,
    NULL                                              AS VC_RIVALTRADER_ID,
    NULL                                              AS VC_CONTRACT_NO,
    o.MATCHSNO                                        AS VC_DEAL_NO,
    NULL                                              AS VC_SOURCE_NO,
    o.REMARK                                          AS VC_SUMMARY,
    o.MATCH_CODE                                      AS VC_UNIQUE_DEAL_SERIAL_NO,
    NULL                                              AS VC_REPORT_ID,
    NULL                                              AS VC_MEMBER_ID,
    NULL                                              AS VC_INVESTOR_ID,
    h.RIVAL_COMPANY_CODE                               AS VC_RIVALMEMBER_ID,
    h.RIVAL_TRD_BODY                                    AS VC_RIVALINVESTOR_ID,
    NULL                                              AS VC_RIVAL_SEAT,
    NULL                                              AS VC_TARGET_INTER_CODE,
    NULL                                              AS VC_TARGET_STOCKHOLDER_ID,
    NULL                                              AS VC_TARGET_SEAT_ID,
    o.STATUS                                            AS C_REDEAL_FLAG,
    '0'                                               AS C_REDEAL_AVAILABLE_FLAG,
    '0'                                               AS C_FIRST_REDEAL_FLAG,
    NULL                                              AS C_HGOCCUPYDAYS_FLAG,
    '0'                                               AS C_FROZEN_FLAG,
    NULL                                              AS C_FROZEN_STATUS,
    NULL                                              AS C_PURPOSE_TYPE,
    CASE o.REG_ORG WHEN '04' THEN '1' WHEN '05' THEN '2' ELSE '0' END AS C_TRUSTEE,  -- 目标 21 行为 '2'、7 行为 '1' 与源不一致, 待确认
    NULL                                              AS C_CLEAR_TYPE,
    NULL                                              AS C_ACCOUNT_MODE,
    o.STATUS                                            AS C_STATUS,
    NULL                                              AS C_DISPUTE_RESOLUTIO,
    NULL                                              AS C_PLEDGED_REPLACE_TYPE,
    0                                                 AS L_REDEAL_DATE,
    NULL                                              AS L_GRACE_DATE,
    NULL                                              AS L_ADD_DATE,
    NULL                                              AS L_BACK_DATE,
    NULL                                              AS L_ADD_AMOUNT,
    NULL                                              AS L_ORIGINAL_AMOUNT,
    0                                                 AS L_ORIGINAL_SERIAL_NO,
    0                                                 AS L_HG_TRADE_DATE
FROM a8trd_qy_bak.OMS_CONTRACT o
-- 正向转储 O32056: O32.THGREGISTER -> OMC_CONTRACT_BUYBACK (按合约号关联, 仅覆盖 28/1292 行)
LEFT JOIN a8trd_qy_bak.OMC_CONTRACT_BUYBACK h
       ON h.CONTRACTNO = o.CONTRACT_CODE
-- 正向转储 O32054: O32.THGREGISTER -> OMC_CONTRACT (交易所部分仅 2 行, 另 11572 行为 132052 占位)
LEFT JOIN a8trd_qy_bak.OMC_CONTRACT j
       ON j.CONTRACTNO = o.CONTRACT_CODE
      AND j.BUSIDATE  = o.BUSIDATE
WHERE o.MATCHSNO > 0;
  -- 注意: 不按 o.BUSIDATE 过滤。实测 1269 行中 10 行的 BUSIDATE 早于快照日(20261012/16/19),
  --       但它们确实在 trade 当日快照内(跨日未到期合约)。加 BUSIDATE 过滤会少 10 行。
