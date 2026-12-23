-- ========================================
-- O32表: THISHOLDINGANALYSIS
-- A8表: H_ICC_COMBSTKBAL
-- 数据库: a8his_qy
-- ========================================

INSERT INTO a8mergetrade.THISHOLDINGANALYSIS (
    c_invest_type,
    vc_inter_code,
    en_t0_amount,
    en_kyt0_amount,
    en_t1_amount,
    en_kyt1_amount,
    C_POSITION_FLAG,
    C_RECORD_TYPE,
    L_BASECOMBI_ID,
    L_DATE,
    L_FUND_ID,
    VC_BIND_SEAT,
    VC_STOCKHOLDER_ID
)
SELECT
    CASE
        WHEN t1.FNC_TOOL_CLASS = '04' THEN '4'
        WHEN t1.FNC_TOOL_CLASS = '01' THEN '1'
        WHEN t1.FNC_TOOL_CLASS = '02' THEN '2'
        WHEN t1.FNC_TOOL_CLASS = '03' THEN '3'
        ELSE NULL
    END AS c_invest_type,
   -- t1.SCR_ID              AS vc_inter_code,
    a8trd_qy_bak.FN_GET_O32_INTER_CODE(t1.SCR_CODE,t1.MKT_CODE) AS  vc_inter_code ,
    t1.CUR_QTY             AS en_t0_amount,
    t1.AVL_QTY             AS en_kyt0_amount,
    NULL                   AS en_t1_amount,
    NULL                   AS en_kyt1_amount,
    t1.TRD_POSITION_TYPE   AS C_POSITION_FLAG,
    0                      AS C_RECORD_TYPE,
    t1.COMB_ID             AS L_BASECOMBI_ID,
    t1.BUSIDATE            AS L_DATE,
    t1.PRODUCT_ID          AS L_FUND_ID,
    -- t1.SEAT_NO             AS VC_BIND_SEAT,
    a8trd_qy_bak.FN_GET_O32_BIND_SEAT(t1.MKT_CODE,t1.SEAT_NO) AS VC_BIND_SEAT,
    a8trd_qy_bak.FN_GET_O32_STOCKHOLDER_ID(t1.MKT_CODE,t1.SECUID) AS VC_STOCKHOLDER_ID
FROM a8his_qy.H_ICC_COMBSTKBAL t1;