-- O32表: TDEALHGMORTAGAGE
-- A8表: OMS_BANK_MATCH_PLEDGE_BOND (质押明细)
--       OMS_BANK_MATCH             (父成交: OUT_MATCHSNO/EXTERNAL_SNO)
-- 数据库: a8trd_qy
-- ========================================
INSERT INTO a8mergetrade.TDEALHGMORTAGAGE (
    l_date,
    l_serial_no,
    l_mortagage_amount,
    c_bail_type,
    c_invest_type,
    c_mortagage_side,
    c_split_status,
    en_ratio,
    l_basecombi_id,
    l_fund_id,
    vc_deal_no,
    l_asset_id,
    vc_inter_code
)
SELECT
    CAST(p.MATCHDATE AS SIGNED)                              AS l_date,                -- int
    CAST(p.MATCHSNO AS SIGNED)                          AS l_serial_no,           -- int, 父成交流水
    CAST(p.PLEDGE_QTY AS DECIMAL(16,2))                     AS l_mortagage_amount,    -- decimal(16,2)
    '1'                                                     AS c_bail_type,           -- char(1)
    RIGHT(p.FNC_TOOL_CLASS, 1)                              AS c_invest_type,         -- char(1), 合约表工具类型
    '1'                                                     AS c_mortagage_side,      -- char(1)
    '1'                                                     AS c_split_status,        -- char(1)
    CAST(p.CONVT_RATIO AS DECIMAL(9,4))                     AS en_ratio,              -- decimal(9,4)
    CAST(p.COMB_ID AS SIGNED)                               AS l_basecombi_id,        -- int
    CAST(p.PRODUCT_ID AS SIGNED)                            AS l_fund_id,             -- int
    LEFT(CAST(b.OUT_MATCHSNO AS CHAR), 64)                  AS vc_deal_no,            -- varchar(64), CR号
    CAST(p.PROJECT_ID AS SIGNED)                            AS l_asset_id,            -- int
    a8trd_qy_bak.FN_GET_O32_INTER_CODE(p.SCR_CODE, p.MKT_CODE)  AS vc_inter_code          -- varchar(8)
FROM a8trd_qy_bak.OMS_BANK_MATCH_PLEDGE_BOND p
JOIN a8trd_qy_bak.OMS_BANK_MATCH b
  ON b.MATCHSNO = p.MATCHSNO
 AND b.MATCHDATE = p.MATCHDATE;