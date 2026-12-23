INSERT INTO a8mergetrade.THGMORTAGAGE (
    L_DATE,
    L_SERIAL_NO,
    L_FUND_ID,
    L_BASECOMBI_ID,
    C_INVEST_TYPE,
    VC_INTER_CODE,
    EN_RATIO,
    L_MORTAGAGE_AMOUNT,
    C_MORTAGAGE_SIDE,
    C_BAIL_TYPE,
    L_ASSET_ID,
    L_MORTGAGE_DATE,
    C_STATUS,
    C_EFFECT_STATUS,
    L_LOSE_EFFICACY_DATE,
    EN_ORIGINAL_INTEREST,
    EN_ORIGINAL_BALANCE,
    EN_MORTGAGE_INTEREST,
    EN_MORTGAGE_BALANCE,
    L_ARCHIVE_DATE,
    VC_DEAL_NO,
    EN_MORTAGAGE_BALANCE,
    EN_MORTAGAGE_PRICE
)
SELECT
    p.MATCHDATE                          AS L_DATE,
    p.MATCHSNO                           AS L_SERIAL_NO,
    p.PRODUCT_ID                         AS L_FUND_ID,
    p.COMB_ID                            AS L_BASECOMBI_ID,
    RIGHT(p.FNC_TOOL_CLASS, 1)            AS C_INVEST_TYPE,
    a8trd_qy_bak.FN_GET_O32_INTER_CODE(
        p.SCR_CODE,
        p.MKT_CODE
    )                                    AS VC_INTER_CODE,
    CASE 
    WHEN p.CONVT_RATIO < 1 THEN p.CONVT_RATIO * 100 
    ELSE p.CONVT_RATIO 
    END                                  AS EN_RATIO, 
    p.PLEDGE_QTY                         AS L_MORTAGAGE_AMOUNT,
    1                                    AS C_MORTAGAGE_SIDE,
    1                                    AS C_BAIL_TYPE,
    p.PROJECT_ID                         AS L_ASSET_ID,
    p.MATCHDATE                          AS L_MORTGAGE_DATE,
    1                                    AS C_STATUS,
    1                                    AS C_EFFECT_STATUS,
    0                                    AS L_LOSE_EFFICACY_DATE,
    NULL                                 AS EN_ORIGINAL_INTEREST,
    NULL                                 AS EN_ORIGINAL_BALANCE,
    NULLIF(p.INTR_AMT, 0)                 AS EN_MORTGAGE_INTEREST,
    NULL                                 AS EN_MORTGAGE_BALANCE,
    NULL                                 AS L_ARCHIVE_DATE,
    'nouse'                              AS VC_DEAL_NO,
    0                                    AS EN_MORTAGAGE_BALANCE,
    0                                    AS EN_MORTAGAGE_PRICE
FROM a8trd_qy_bak.OMC_BANK_MATCH_PLEDGE_BOND p;
