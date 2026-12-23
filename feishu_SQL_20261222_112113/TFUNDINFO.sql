-- 基金信息表 TFUNDINFO；按同名视图全部 184 个输出字段生成。
-- VC_PERMIT_MARKET 按 1_data_init/2_01_COMMON_DICT_CVT.sql 的 890000 映射转换逗号分隔市场代码。

INSERT INTO a8mergetrade.TFUNDINFO (
    L_FUND_ID,
    VC_FUND_CODE,
    VC_FUND_NAME,
    VC_FUND_CAPTION,
    L_DEFAULT_ASSET,
    L_DEFAULT_COMBI,
    L_OPEN_DATE,
    C_FUND_TYPE,
    C_FUND_STATUS,
    VC_REMARKS,
    L_END_DATE,
    EN_FUND_SHARE,
    L_LOCAL_CUSTODIAN,
    L_FOREIGN_CUSTODIAN,
    VC_PERMIT_MARKET,
    C_MULTI_CURRENCY,
    VC_COLLECT_CURRENCY_NO,
    L_BEENTRUST_NO,
    VC_BANK_NAME,
    VC_TRUST_ACCOUNT,
    VC_ACCOUNT_NAME,
    L_ORG_ID,
    L_DEPT_ID,
    L_SJSGZJ_WS,
    C_BANKBOND_GZ_DECIMAL,
    VC_OPEN_RANGE,
    C_GENHG_BZJ_MODE,
    C_INTEREST_CLASS,
    C_VALUE_CLASS,
    C_CHECK_TYPE,
    L_BANK_ID,
    VC_CURRENCY_NO,
    C_CASH_ADDUP,
    C_LIQUIDATE_ALONE,
    C_TN_LIQUIDATE,
    L_LIQUIDATE_TIME,
    L_BUSINESS_DATE,
    L_LIQUIDATE_DATE,
    C_LONG_STOP_TYPE,
    L_NET_PRICE_DIGITS,
    C_FROZEN_DAY_TYPE,
    L_FROZEN_DAYS,
    C_TAX_TYPE,
    C_OUT_BOND_TYPE,
    C_ACCOUNTANT_TYPE,
    C_FALOAD_STATE,
    VC_SEQUARE_CODE,
    VC_TA_CODE,
    C_NEED_FA,
    C_FADEAL_STATE,
    C_CHANGE_METHOD,
    C_SYNONYM_FLAG,
    VC_BANK_ACCOUNT,
    C_CALCULATE_TYPE,
    VC_CASH_CONTROL_POINT,
    VC_STOCK_CONTROL_POINT,
    L_BRANCH_DATE,
    C_ACCOUNT_TYPE,
    C_TAX_FLAG,
    L_PAPER_NO,
    L_PATTERN_ID,
    VC_OBJECT_CODE,
    C_BOND_RISK_VALUE,
    C_GROUPFA,
    C_TASETTLE_TYPE,
    VC_SUBCONTRACT_NO,
    VC_INTRABANK_NO,
    VC_PAY_NO,
    C_BOND_RISK_COST,
    EN_FOREIGH_QUOTA,
    L_APPLY_EXCHANGE_DAYS,
    L_REDEMPTION_EXCHANGE_DAYS,
    VC_FOREIGN_TRUST_ACCOUNT,
    C_INVEST_DIRECTION,
    C_MARKET_TYPE,
    VC_PERMIT_ETFS,
    C_INVEST_TYPE,
    C_USE_LOOSE_BALANCE,
    C_ETF_VALUE_TYPE,
    C_FUTURE_LIQUIDATE_ALONE,
    C_FUTURES_INVEST_TYPE,
    C_BONDACCOUNT_TYPE,
    VC_BANK_LINKMAN,
    VC_BANK_PHONE,
    VC_BANK_FAX,
    VC_PROVINCECODE,
    VC_CITY,
    L_SET_NO,
    C_BOND_STOP_TYPE,
    C_GX_CASH_LINKED,
    L_TADEAL_SERIALNO,
    L_FUTURE_BRANCH_DATE,
    VC_SHCLEARING_ACCOUNT,
    C_RZ_TYPE,
    EN_RZ_LIMIT,
    VC_RZ_ITEMS,
    EN_FUTURE_STOPLOSS_RATIO,
    C_FROZEN_BYASSET,
    VC_FAIMP_SOURCE,
    L_FROZEN_START_DAYS,
    VC_FA_NET_NAME,
    C_TRADE_TYPE,
    C_CLASS_BOND_TYPE,
    L_YYSH_CASH_FROZEN,
    L_YYSH_STOCK_FROZEN,
    EN_NAVTOSUB_RATIO,
    C_EXCHANGE_ABS_TYPE,
    C_BANK_ABS_TYPE,
    VC_BANK_ACCOUNT_NAME,
    VC_SHCLEARING_ACCOUNT_NAME,
    L_ASSET_REF_TIME,
    L_APPROVAL_OPERATOR_NO,
    C_ZZD_TYPE,
    C_EXCHANGE_NET_TYPE,
    C_INITIALIZTION_FLAG,
    C_INACTIVE_TYPE,
    EN_FUND_FACEVALUE,
    EN_FACT_COLLECT,
    EN_FACT_COLLECT_SHARES,
    C_ZQ_GZMS,
    C_YHJZQ_PRICE_SOURCE,
    C_JYSZQ_PRICE_SOURCE,
    C_FA_PRECISION_MODE,
    C_COMMISION_MODE,
    VC_FUND_ID,
    C_HGZCFKJS_MODE,
    L_SJSKZZGZJ_WZ,
    VC_FUND_VALUE_UPSEAT,
    C_UC_QHLIQ_FLAG,
    C_UFT_TRADE,
    C_APPROVE_MODE,
    L_LAST_IMPORT_DATE,
    C_GZXYZR_VALUE_TYPE,
    C_JYSSMZ_VALUE_TYPE,
    VC_TIMESTAMP,
    C_GGTGZJGXS_MODE,
    L_CANCEL_DATE,
    L_GGT_SET_NO,
    C_JYSQJJYZQ_VALUE_MODE,
    C_LIQUIDATE_STATUS,
    C_FUTURES_LIQUIDATE_STATUS,
    C_AGENT_TYPE,
    VC_DEFAULT_SALEORG,
    L_PROVISION_ASSET,
    VC_CHECK_SALEORG,
    C_TRADE_SETTLE_MODE,
    C_FUNDFLOW_TYPE,
    L_VALUEMODEL_ID,
    C_GGT_TAX_FLAG,
    L_LAST_SS_DAY,
    C_AUPRICE_VALUE_TYPE,
    C_DEPT_TYPE,
    VC_FUND_MANAGERS,
    C_QS_SETTLE_MODE,
    C_LIQ_FLAG,
    VC_PLEDGE_ACCOUNT,
    C_INDEX_CHANGE_DATE,
    C_RESACCOUNT_TYPE,
    L_HEDGEYE_DAY,
    C_RAISE_TYPE,
    C_OPERATE_TYPE,
    VC_BANKCUST_CODE,
    VC_INSTITUT_CODE,
    L_VIRTUAL_COMBI_ID,
    C_BANK_ACCOUNT_TYPE,
    C_SHCLEARING_ACCOUNT_TYPE,
    VC_FUND_RECORD_CODE,
    L_SHZQGZJ_WS,
    VC_DISCOUNT_RESTYPE,
    L_SHSMZ_WS,
    C_CUSTOM_TYPE,
    EN_BUY_RATIO,
    EN_SALE_RATIO,
    EN_LIMIT_BALANCE,
    C_GGT_PAYMENT_POINT,
    C_GGT_SETTLEMENT_POINT,
    C_GGT_ASSETNETSALE_AVAILABLE,
    C_DAYEND_FLAG,
    L_SHKZZGZJ_WS,
    VC_AUTOSETTLE_FLAG,
    VC_UNFROZEN_FLAG,
    C_GGT_ADVANCEDIF_METHOD,
    C_GGT_ADVANCEDIF_POINT,
    VC_ZRTPARTICIPANT_CODE
)
SELECT
    a.product_id AS L_FUND_ID,
    a.product_code AS VC_FUND_CODE,
    a.product_name AS VC_FUND_NAME,
    a.PRODUCT_FULLNAME AS VC_FUND_CAPTION,
    COALESCE(b.project_id, 0) AS L_DEFAULT_ASSET,
    COALESCE(b.comb_id, 0) AS L_DEFAULT_COMBI,
    a.OPEN_DATE AS L_OPEN_DATE,
    a.PRODUCT_TYPE AS C_FUND_TYPE,
    case when a.PRODUCT_STATUS = '1' then '2' else '5' end AS C_FUND_STATUS,
    a.REMARK AS VC_REMARKS,
    a.END_DATE AS L_END_DATE,
    COALESCE(c.PRODUCT_SHARE, 0) AS EN_FUND_SHARE,
    CASE WHEN TRIM(e.BANK_NAME) REGEXP '^[0-9]{1,10}$' THEN CAST(TRIM(e.BANK_NAME) AS UNSIGNED) END AS L_LOCAL_CUSTODIAN,
    NULL AS L_FOREIGN_CUSTODIAN,
    (
        WITH RECURSIVE market_tokens (ord, rest, token) AS (
            SELECT 0, CONCAT(TRIM(d.permit_invest_mkt), ','), CAST(NULL AS CHAR(32))
            UNION ALL
            SELECT ord + 1,
                   SUBSTRING(rest, LOCATE(',', rest) + 1),
                   TRIM(SUBSTRING(rest, 1, LOCATE(',', rest) - 1))
            FROM market_tokens
            WHERE rest IS NOT NULL AND rest <> '' AND LOCATE(',', rest) > 0 AND ord < 100
        ), converted AS (
            SELECT ord, token,
                   CASE token
                    WHEN '001' THEN '1'
                    WHEN '002' THEN '2'
                    WHEN '003' THEN '5'
                    WHEN '004' THEN '6'
                    WHEN '005' THEN 'H'
                    WHEN '006' THEN 'j'
                    WHEN '007' THEN '7'
                    WHEN '009' THEN '4'
                    WHEN '010' THEN '9'
                    WHEN '011' THEN '3'
                    WHEN '012' THEN 'k'
                    WHEN '013' THEN '6'
                    WHEN '014' THEN '6'
                    WHEN '015' THEN 'n'
                    WHEN '016' THEN 'o'
                    WHEN '018' THEN 'r'
                    WHEN '019' THEN 'i'
                    WHEN '999' THEN '6'
                       ELSE NULL
                   END AS o32_code
            FROM market_tokens
            WHERE ord > 0 AND token IS NOT NULL AND token <> ''
        )
        SELECT CASE
            WHEN COUNT(*) = 0 THEN NULL
            WHEN SUM(o32_code IS NULL) > 0 THEN
                SUBSTRING_INDEX(GROUP_CONCAT(CASE WHEN o32_code IS NULL THEN token END ORDER BY ord SEPARATOR ','), ',', 1)
            ELSE GROUP_CONCAT(o32_code ORDER BY ord SEPARATOR ',')
        END
        FROM converted
    ) AS VC_PERMIT_MARKET,
    '0' AS C_MULTI_CURRENCY,
    CASE a.RAISE_CUR WHEN '0' THEN 'CNY' WHEN '1' THEN 'HKD' WHEN '2' THEN 'USD' END AS VC_COLLECT_CURRENCY_NO,
    NULL AS L_BEENTRUST_NO,
    e.BANK_NAME AS VC_BANK_NAME,
    e.BANKACC AS VC_TRUST_ACCOUNT,
    e.BANKACC_NAME AS VC_ACCOUNT_NAME,
    NULLIF(TRIM(a.ORGID), '') AS L_ORG_ID,
    CAST(a.ORGID AS SIGNED) AS L_DEPT_ID,
    3 AS L_SJSGZJ_WS,
    '2' AS C_BANKBOND_GZ_DECIMAL,
    '' AS VC_OPEN_RANGE,
    '' AS C_GENHG_BZJ_MODE,
    '1' AS C_INTEREST_CLASS,
    case f.MKT_VAL_CALCMTD when '1' then '1' when '2' then '2' when '3' then '3' else '4' end AS C_VALUE_CLASS,
    ' ' AS C_CHECK_TYPE,
    0 AS L_BANK_ID,
    CASE a.RAISE_CUR WHEN '0' THEN 'CNY' WHEN '1' THEN 'HKD' WHEN '2' THEN 'USD' END AS VC_CURRENCY_NO,
    ' ' AS C_CASH_ADDUP,
    ' ' AS C_LIQUIDATE_ALONE,
    f.VALU_DATE_TYPE AS C_TN_LIQUIDATE,
    0 AS L_LIQUIDATE_TIME,
    a.BUSIDATE AS L_BUSINESS_DATE,
    a.BUSIDATE AS L_LIQUIDATE_DATE,
    COALESCE(f.LONG_STOP_SCR_VALU_TYPE, '2') AS C_LONG_STOP_TYPE,
    COALESCE(f.NAV_DIGIT, 4) AS L_NET_PRICE_DIGITS,
    COALESCE(g.PROVISION_FRZ_MTD, '1') AS C_FROZEN_DAY_TYPE,
    COALESCE(g.PROVISION_FRZ_DAYS, 1) AS L_FROZEN_DAYS,
    ' ' AS C_TAX_TYPE,
    f.IB_BOND_VALU AS C_OUT_BOND_TYPE,
    ' ' AS C_ACCOUNTANT_TYPE,
    ' ' AS C_FALOAD_STATE,
    a.SETT_PARTI_OPER_ID AS VC_SEQUARE_CODE,
    COALESCE(h.TA_CODE, ' ') AS VC_TA_CODE,
    ' ' AS C_NEED_FA,
    ' ' AS C_FADEAL_STATE,
    f.VALU_SCR_CODE_CONV_MODE AS C_CHANGE_METHOD,
    ' ' AS C_SYNONYM_FLAG,
    cust.VC_BANK_ACCOUNT AS VC_BANK_ACCOUNT,
    f.CALC_TYPE AS C_CALCULATE_TYPE,
    i.CASH_CTRL_POINT AS VC_CASH_CONTROL_POINT,
    i.SCR_CTRL_POINT AS VC_STOCK_CONTROL_POINT,
    0 AS L_BRANCH_DATE,
    a.ACC_ACCSET_TYPE AS C_ACCOUNT_TYPE,
    f.DIVD_CALCMTD AS C_TAX_FLAG,
    0 AS L_PAPER_NO,
    0 AS L_PATTERN_ID,
    ' ' AS VC_OBJECT_CODE,
    f.BOND_RISK_MKT_VAL_CALC AS C_BOND_RISK_VALUE,
    '0' AS C_GROUPFA,
    '0' AS C_TASETTLE_TYPE,
    ' ' AS VC_SUBCONTRACT_NO,
    e.INTER_BANK_NO AS VC_INTRABANK_NO,
    e.LARGE_AMT_PAY_SNO AS VC_PAY_NO,
    f.BOND_RISK_MKT_VAL_CALC AS C_BOND_RISK_COST,
    0 AS EN_FOREIGH_QUOTA,
    0 AS L_APPLY_EXCHANGE_DAYS,
    0 AS L_REDEMPTION_EXCHANGE_DAYS,
    ' ' AS VC_FOREIGN_TRUST_ACCOUNT,
    0 AS C_INVEST_DIRECTION,
    ' ' AS C_MARKET_TYPE,
    ' ' AS VC_PERMIT_ETFS,
    CASE cb.PERMIT_FNC_TOOL_CLASS WHEN '01' THEN '1' WHEN '02' THEN '2' WHEN '03' THEN '3' WHEN '04' THEN '4' END AS C_INVEST_TYPE,
    '0' AS C_USE_LOOSE_BALANCE,
    '1' AS C_ETF_VALUE_TYPE,
    '0' AS C_FUTURE_LIQUIDATE_ALONE,
    ' ' AS C_FUTURES_INVEST_TYPE,
    ' ' AS C_BONDACCOUNT_TYPE,
    ' ' AS VC_BANK_LINKMAN,
    ' ' AS VC_BANK_PHONE,
    ' ' AS VC_BANK_FAX,
    e.PROVINCE AS VC_PROVINCECODE,
    e.CITY AS VC_CITY,
    0 AS L_SET_NO,
    '0' AS C_BOND_STOP_TYPE,
    '0' AS C_GX_CASH_LINKED,
    0 AS L_TADEAL_SERIALNO,
    0 AS L_FUTURE_BRANCH_DATE,
    cust.VC_SHCLEARING_ACCOUNT AS VC_SHCLEARING_ACCOUNT,
    ' ' AS C_RZ_TYPE,
    0 AS EN_RZ_LIMIT,
    ' ' AS VC_RZ_ITEMS,
    0 AS EN_FUTURE_STOPLOSS_RATIO,
    '0' AS C_FROZEN_BYASSET,
    ' ' AS VC_FAIMP_SOURCE,
    1 AS L_FROZEN_START_DAYS,
    ' ' AS VC_FA_NET_NAME,
    '0' AS C_TRADE_TYPE,
    '0' AS C_CLASS_BOND_TYPE,
    0 AS L_YYSH_CASH_FROZEN,
    0 AS L_YYSH_STOCK_FROZEN,
    0 AS EN_NAVTOSUB_RATIO,
    CASE f.MKT_ABS_VALU_TYPE WHEN '2' THEN '1' END AS C_EXCHANGE_ABS_TYPE,
    CASE f.IB_ABS_VALU_TYPE WHEN '2' THEN '1' END AS C_BANK_ABS_TYPE,
    cust.VC_BANK_ACCOUNT_NAME AS VC_BANK_ACCOUNT_NAME,
    cust.VC_SHCLEARING_ACCOUNT_NAME AS VC_SHCLEARING_ACCOUNT_NAME,
    10 AS L_ASSET_REF_TIME,
    0 AS L_APPROVAL_OPERATOR_NO,
    '1' AS C_ZZD_TYPE,
    f.MKT_BOND_VALU_TYPE AS C_EXCHANGE_NET_TYPE,
    '0' AS C_INITIALIZTION_FLAG,
    '0' AS C_INACTIVE_TYPE,
    0 AS EN_FUND_FACEVALUE,
    0 AS EN_FACT_COLLECT,
    0 AS EN_FACT_COLLECT_SHARES,
    '1' AS C_ZQ_GZMS,
    '1' AS C_YHJZQ_PRICE_SOURCE,
    '1' AS C_JYSZQ_PRICE_SOURCE,
    '2' AS C_FA_PRECISION_MODE,
    '1' AS C_COMMISION_MODE,
    CAST(a.PRODUCT_ID AS CHAR) AS VC_FUND_ID,
    '0' AS C_HGZCFKJS_MODE,
    0 AS L_SJSKZZGZJ_WZ,
    ' ' AS VC_FUND_VALUE_UPSEAT,
    '3' AS C_UC_QHLIQ_FLAG,
    '2' AS C_UFT_TRADE,
    '1' AS C_APPROVE_MODE,
    0 AS L_LAST_IMPORT_DATE,
    '1' AS C_GZXYZR_VALUE_TYPE,
    '1' AS C_JYSSMZ_VALUE_TYPE,
    ' ' AS VC_TIMESTAMP,
    '1' AS C_GGTGZJGXS_MODE,
    0 AS L_CANCEL_DATE,
    0 AS L_GGT_SET_NO,
    '2' AS C_JYSQJJYZQ_VALUE_MODE,
    '2' AS C_LIQUIDATE_STATUS,
    '2' AS C_FUTURES_LIQUIDATE_STATUS,
    ' ' AS C_AGENT_TYPE,
    ' ' AS VC_DEFAULT_SALEORG,
    0 AS L_PROVISION_ASSET,
    ' ' AS VC_CHECK_SALEORG,
    '2' AS C_TRADE_SETTLE_MODE,
    '0' AS C_FUNDFLOW_TYPE,
    0 AS L_VALUEMODEL_ID,
    '1' AS C_GGT_TAX_FLAG,
    1 AS L_LAST_SS_DAY,
    '1' AS C_AUPRICE_VALUE_TYPE,
    '1' AS C_DEPT_TYPE,
    ' ' AS VC_FUND_MANAGERS,
    '1' AS C_QS_SETTLE_MODE,
    '0' AS C_LIQ_FLAG,
    ' ' AS VC_PLEDGE_ACCOUNT,
    0 AS C_INDEX_CHANGE_DATE,
    ' ' AS C_RESACCOUNT_TYPE,
    0 AS L_HEDGEYE_DAY,
    ' ' AS C_RAISE_TYPE,
    ' ' AS C_OPERATE_TYPE,
    ' ' AS VC_BANKCUST_CODE,
    ' ' AS VC_INSTITUT_CODE,
    0 AS L_VIRTUAL_COMBI_ID,
    '1' AS C_BANK_ACCOUNT_TYPE,
    '1' AS C_SHCLEARING_ACCOUNT_TYPE,
    ' ' AS VC_FUND_RECORD_CODE,
    2 AS L_SHZQGZJ_WS,
    ' ' AS VC_DISCOUNT_RESTYPE,
    4 AS L_SHSMZ_WS,
    ' ' AS C_CUSTOM_TYPE,
    0 AS EN_BUY_RATIO,
    0 AS EN_SALE_RATIO,
    0 AS EN_LIMIT_BALANCE,
    '1' AS C_GGT_PAYMENT_POINT,
    av.HK_CASHAVL_MODE AS C_GGT_SETTLEMENT_POINT,
    av.HK_CASHAVL_MODE AS C_GGT_ASSETNETSALE_AVAILABLE,
    '0' AS C_DAYEND_FLAG,
    3 AS L_SHKZZGZJ_WS,
    ' ' AS VC_AUTOSETTLE_FLAG,
    ' ' AS VC_UNFROZEN_FLAG,
    '2' AS C_GGT_ADVANCEDIF_METHOD,
    '1' AS C_GGT_ADVANCEDIF_POINT,
    ' ' AS VC_ZRTPARTICIPANT_CODE
FROM a8trd_qy_bak.OMC_FUND a

         LEFT JOIN (SELECT a1.product_id, a1.project_id, b1.COMB_ID
                    FROM a8trd_qy_bak.OMC_PROJECTACCT a1
                             LEFT JOIN a8trd_qy_bak.OMC_COMBLINKPROJECT b1
                                       ON a1.PRODUCT_ID = b1.PRODUCT_ID
                                           AND a1.PROJECT_ID = b1.PROJECT_ID
                    WHERE a1.DEF_PROJECT_FLAG = '1'
                      AND b1.COMB_DEF_FLAG = '1') b ON a.PRODUCT_ID = b.PRODUCT_ID


         LEFT JOIN a8trd_qy_bak.OMC_FUNDASSET c
                   ON a.PRODUCT_ID = c.PRODUCT_ID


         LEFT JOIN (SELECT a2.PRODUCT_ID, b2.permit_invest_mkt
                    FROM a8trd_qy_bak.OMC_FUNDCTRL a2
                             LEFT JOIN a8trd_qy_bak.OMC_BUSIMODEL b2
                                       ON a2.busi_deal_model = b2.model_id) d ON a.PRODUCT_ID = d.PRODUCT_ID


         LEFT JOIN a8trd_qy_bak.OMC_FUNDCTDNACCT e
                   ON a.PRODUCT_ID = e.PRODUCT_ID
                       AND a.RAISE_CUR = e.CCY_TYPE


         LEFT JOIN (SELECT a3.PRODUCT_ID,
                           b3.LONG_STOP_SCR_VALU_TYPE,
                           b3.NAV_DIGIT,
                           b3.MKT_VAL_CALCMTD,
                           b3.VALU_SCR_CODE_CONV_MODE,
                           b3.VALU_DATE_TYPE,
                           b3.BOND_RISK_MKT_VAL_CALC,
                           b3.IB_BOND_VALU,
                           b3.CALC_TYPE,
                           b3.DIVD_CALCMTD,
                           b3.MKT_ABS_VALU_TYPE,
                           b3.IB_ABS_VALU_TYPE,
                           b3.MKT_BOND_VALU_TYPE
                    FROM a8trd_qy_bak.OMC_FUNDCTRL a3
                             LEFT JOIN a8trd_qy_bak.OMC_FA_ASSETMODEL b3
                                       ON a3.FA_ASSET_MODEL = b3.model_id) f ON a.PRODUCT_ID = f.PRODUCT_ID


         LEFT JOIN (SELECT a4.PRODUCT_ID, b4.PROVISION_FRZ_MTD, b4.PROVISION_FRZ_DAYS
                    FROM a8trd_qy_bak.OMC_FUNDCTRL a4
                             LEFT JOIN a8trd_qy_bak.OMC_SETTCTRLMODEL b4
                                       ON a4.SETT_CTRL_MODEL = b4.model_id) g ON a.PRODUCT_ID = g.PRODUCT_ID


         LEFT JOIN (SELECT a5.PRODUCT_ID, b5.TA_CODE
                    FROM a8trd_qy_bak.OMC_FUNDCTRL a5
                             LEFT JOIN a8trd_qy_bak.OMC_TAMODEL b5
                                       ON a5.TA_MODEL = b5.MODEL_ID) h ON a.PRODUCT_ID = h.PRODUCT_ID


         LEFT JOIN (SELECT a6.PRODUCT_ID, b6.CASH_CTRL_POINT, b6.SCR_CTRL_POINT
                    FROM a8trd_qy_bak.OMC_FUNDCTRL a6
                             LEFT JOIN a8trd_qy_bak.OMC_AVLCTRLMODEL b6
                                       ON a6.CASH_CTRL_MODEL = b6.model_id) i ON a.PRODUCT_ID = i.PRODUCT_ID
         LEFT JOIN a8trd_qy_bak.OMC_COMB cb ON cb.COMB_ID = b.COMB_ID
         LEFT JOIN a8trd_qy_bak.OMC_FUNDCTRL fc ON fc.PRODUCT_ID = a.PRODUCT_ID
         LEFT JOIN a8trd_qy_bak.OMC_AVLCALCMODEL av ON av.MODEL_ID = fc.CASH_CALC_MODEL
         -- 按登记机构区分中债登与上清所。只取资金账户归属唯一、且每个产品在该机构仅有一条明细的记录。
         LEFT JOIN (
             SELECT links.PRODUCT_ID,
                    CASE WHEN COUNT(CASE WHEN sd.REG_ORG = '04' THEN 1 END) = 1
                         THEN MAX(CASE WHEN sd.REG_ORG = '04' THEN sd.CTDN_ACC END) END AS VC_BANK_ACCOUNT,
                    CASE WHEN COUNT(CASE WHEN sd.REG_ORG = '04' THEN 1 END) = 1
                         THEN MAX(CASE WHEN sd.REG_ORG = '04' THEN sd.CTDN_ACC_NAME END) END AS VC_BANK_ACCOUNT_NAME,
                    CASE WHEN COUNT(CASE WHEN sd.REG_ORG = '05' THEN 1 END) = 1
                         THEN MAX(CASE WHEN sd.REG_ORG = '05' THEN sd.CTDN_ACC END) END AS VC_SHCLEARING_ACCOUNT,
                    CASE WHEN COUNT(CASE WHEN sd.REG_ORG = '05' THEN 1 END) = 1
                         THEN MAX(CASE WHEN sd.REG_ORG = '05' THEN sd.CTDN_ACC_NAME END) END AS VC_SHCLEARING_ACCOUNT_NAME
             FROM a8trd_qy_bak.OMC_SECUIDDETAIL sd
             JOIN a8trd_qy_bak.OMC_SECUID su ON su.MKT_CODE = sd.MKT_CODE AND su.SECUID = sd.SECUID
             JOIN (
                 SELECT lk.FUNDACCT, MIN(pr.PRODUCT_ID) AS PRODUCT_ID
                 FROM a8trd_qy_bak.OMC_FUNDACCTLINK lk
                 JOIN a8trd_qy_bak.OMC_PROJECTACCT pr ON pr.PROJECT_ID = lk.PROJECT_ID
                 GROUP BY lk.FUNDACCT
                 HAVING COUNT(DISTINCT pr.PRODUCT_ID) = 1
             ) links ON links.FUNDACCT = su.FUNDACCT
             WHERE sd.MKT_CODE = '003' AND sd.REG_ORG IN ('04', '05')
             GROUP BY links.PRODUCT_ID
         ) cust ON cust.PRODUCT_ID = a.PRODUCT_ID;

-- 验证报错与数据差异记录（2026-11-02）
-- 1. 多值市场字典：视图 VC_PERMIT_MARKET 调用 F_GET_DICT_CVT_BY_SUBITEMS('890000', d.permit_invest_mkt)；a8trd_qy 已创建同名函数，但库内实现只查单个 SUBITEM，且 SYS_DICTVALUE_CVT 中 DICTITEM='890000' 当前为 0 行；无 MySQL 执行报错。
-- 报错点：插入列 VC_PERMIT_MARKET 对应的多值函数表达式；106 行源数据中 98 行包含逗号分隔的多个市场代码。
-- 原因：直接调用现有函数会原样返回未转换的代码串，不符合项目 Oracle 函数逐项转换的意图。
-- 处理：按 1_data_init/2_01_COMMON_DICT_CVT.sql 中 890000 的明确映射逐项转换，保留顺序并以逗号连接；当前 106 行的市场代码均有映射，临时表验证通过。
-- 2. Oracle 空字符串与数值列：视图对 L_LOCAL_CUSTODIAN、L_FOREIGN_CUSTODIAN、L_BEENTRUST_NO 输出 ''，三个目标字段均为可空 INT；无 MySQL 执行报错。
-- 原因：Oracle 将空字符串视为 NULL，而 MySQL 严格模式不能把 '' 插入 INT。
-- 处理：三个查询表达式均改为 NULL，当前 106 行均按该规则输出；不编造托管行或受托人编号。
-- 3. 数据量核对：a8trd_qy_bak.OMC_FUND 有 106 行，保留视图全部 LEFT JOIN 后仍为 106 行，临时表插入 106 行；无 MySQL 执行报错、无源行缺口。
-- 验证结果：全部 184 个视图输出字段与目标列逐一配对，EXPLAIN 通过；同结构临时表插入 106 行、0 条警告，已回滚并删除临时表。真实目标表未修改。
-- 4. 2026-12-18 按基金信息清单调整 26 项。保留单币种和计息方式常量。目标表无 EN_UNTRANSFERED_INVEST。
-- 两项 ABS 估值方式按 O32011 的明确分支反转。基金类型、银行间债券估值方式无法从正向规则唯一还原，按清单取源值，需复核。
-- BANK_NAME 仅在为有效数字时转为托管行编号。当前无有效值，托管账号也无唯一产品归属。
-- 本次 184 列对齐，同结构临时表验证 107 行，0 警告，L_FUND_ID 与 trade 共同 107 个。未写入真实表。
