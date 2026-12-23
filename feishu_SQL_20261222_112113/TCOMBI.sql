-- 投资组合表 TCOMBI；依据同名视图于 2026-11-02 重新生成，目标迁移策略为先清空再全量插入。
-- 单值字典函数使用 a8trd_qy 中已创建且语义一致的函数；多值函数的库内实现不符合原视图语义，已在查询中转换。
-- 2026-11-04 复验：C_INVEST_TYPE 字典已装载，原截位问题已解决；清空语句仍保持注释，见备注 5。
-- TRUNCATE TABLE a8mergetrade.TCOMBI;

INSERT INTO a8mergetrade.TCOMBI (
    L_FUND_ID,
    L_ASSET_ID,
    L_COMBI_ID,
    VC_COMBI_NO,
    VC_COMBI_NAME,
    C_COMBI_STATUS,
    C_FUTURES_INVEST_TYPE,
    C_COMBI_CLASS,
    L_SETUP_DATE,
    L_END_DATE,
    EN_REMARK,
    VC_REMARK,
    -- C_INVEST_TYPE,
    -- VC_STOCKTYPE_RIGHT,
    VC_ENTRDIRE_RIGHT,
    L_PARAM_ID,
    C_JOIN_DISTRIBUTE,
    EN_FUND_VALUE_RATIO,
    -- EN_TARGET_BALANCE,
    VC_COMBI_IDENTIFIER,
    -- VC_PERMIT_MARKET,
    -- VC_PERMIT_BUSIN_CLASS,
    L_EXPONENT_ID,
    C_INVEST_TYPE_PA,
    C_APPEND_ENTRUST,
    C_APPEND_ENTRUST_QH,
    VC_WS_TRADELEVEL,
    VC_WX_TRADELEVEL,
    VC_APPLY_BUSIN_CLASS,
    C_FAIR_TRADE,
    -- L_BID_COMBI_ID,
    -- L_BAIL_COMBI_ID,
    -- VC_TIMESTAMP,
    -- C_ASSET_TYPE,
    VC_OTC_FUND_ACCOUNT,
    VC_OTC_PARTICIPANT_CODE,
    VC_STORMCOMPANY_IDS,
    VC_STRATEGY_NAME
)
SELECT
    a.product_id AS L_FUND_ID,
    a.project_id AS L_ASSET_ID,
    a.comb_id AS L_COMBI_ID,
    LEFT(CASE WHEN b.comb_code IS NULL THEN CAST(a.comb_id AS CHAR) ELSE b.comb_code END, 16) AS VC_COMBI_NO,
    LEFT(SUBSTRING_INDEX(b.comb_name, '_', 1), 64) AS VC_COMBI_NAME,
    LEFT(a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890057', b.comb_status), 1) AS C_COMBI_STATUS,
    'a' AS C_FUTURES_INVEST_TYPE,
    LEFT(a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890056', b.comb_type), 1) AS C_COMBI_CLASS,
    CAST(SUBSTRING(b.create_date_time, 1, 8) AS UNSIGNED) AS L_SETUP_DATE,
    0 AS L_END_DATE,
    0 AS EN_REMARK,
    LEFT(b.REMARK, 128) AS VC_REMARK,
    -- LEFT(a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890055', b.PERMIT_FNC_TOOL_CLASS), 1) AS C_INVEST_TYPE,
    -- LEFT((
        -- WITH RECURSIVE tokens (ord, rest, token) AS (
            -- SELECT 0, CONCAT(TRIM(b.PERMIT_SCR_TYPE), ','), CAST(NULL AS CHAR(1024))
            -- UNION ALL
            -- SELECT ord + 1,
                   -- SUBSTRING(rest, LOCATE(',', rest) + 1),
                   -- TRIM(SUBSTRING(rest, 1, LOCATE(',', rest) - 1))
            -- FROM tokens
            -- WHERE rest IS NOT NULL AND rest <> '' AND LOCATE(',', rest) > 0 AND ord < 1000
        -- )
        -- SELECT CASE
            -- WHEN COUNT(*) = 0 THEN NULL
            -- WHEN SUM(d.SUBITEM_O32 IS NULL) > 0 THEN
                -- SUBSTRING_INDEX(
                    -- GROUP_CONCAT(CASE WHEN d.SUBITEM_O32 IS NULL THEN tokens.token END ORDER BY tokens.ord SEPARATOR ','),
                    -- ',', 1)
            -- ELSE GROUP_CONCAT(d.SUBITEM_O32 ORDER BY tokens.ord SEPARATOR ',')
        -- END
        -- FROM tokens
        -- LEFT JOIN a8trd_qy_bak.SYS_DICTVALUE_CVT d
            -- ON d.DICTITEM = '889004' AND d.SUBITEM = tokens.token
        -- WHERE tokens.ord > 0 AND tokens.token IS NOT NULL AND tokens.token <> ''
    -- ), 512) AS VC_STOCKTYPE_RIGHT,
    LEFT((
        WITH RECURSIVE tokens (ord, rest, token) AS (
            SELECT 0, CONCAT(TRIM(b.PERMIT_BSFLAG), ','), CAST(NULL AS CHAR(1024))
            UNION ALL
            SELECT ord + 1,
                   SUBSTRING(rest, LOCATE(',', rest) + 1),
                   TRIM(SUBSTRING(rest, 1, LOCATE(',', rest) - 1))
            FROM tokens
            WHERE rest IS NOT NULL AND rest <> '' AND LOCATE(',', rest) > 0 AND ord < 1000
        )
        SELECT CASE
            WHEN COUNT(*) = 0 THEN NULL
            WHEN SUM(d.SUBITEM_O32 IS NULL) > 0 THEN
                SUBSTRING_INDEX(
                    GROUP_CONCAT(CASE WHEN d.SUBITEM_O32 IS NULL THEN tokens.token END ORDER BY tokens.ord SEPARATOR ','),
                    ',', 1)
            ELSE GROUP_CONCAT(d.SUBITEM_O32 ORDER BY tokens.ord SEPARATOR ',')
        END
        FROM tokens
        LEFT JOIN a8trd_qy_bak.SYS_DICTVALUE_CVT d
            ON d.DICTITEM = '890058' AND d.SUBITEM = tokens.token
        WHERE tokens.ord > 0 AND tokens.token IS NOT NULL AND tokens.token <> ''
    ), 512) AS VC_ENTRDIRE_RIGHT,
    0 AS L_PARAM_ID,
    ' ' AS C_JOIN_DISTRIBUTE,
    0 AS EN_FUND_VALUE_RATIO,
    -- 0 AS EN_TARGET_BALANCE,
    ' ' AS VC_COMBI_IDENTIFIER,
    -- LEFT((
        -- WITH RECURSIVE tokens (ord, rest, token) AS (
            -- SELECT 0, CONCAT(TRIM(b.PERMIT_INVEST_MKT), ','), CAST(NULL AS CHAR(1024))
            -- UNION ALL
            -- SELECT ord + 1,
                   -- SUBSTRING(rest, LOCATE(',', rest) + 1),
                   -- TRIM(SUBSTRING(rest, 1, LOCATE(',', rest) - 1))
            -- FROM tokens
            -- WHERE rest IS NOT NULL AND rest <> '' AND LOCATE(',', rest) > 0 AND ord < 1000
        -- )
        -- SELECT CASE
            -- WHEN COUNT(*) = 0 THEN NULL
            -- WHEN SUM(d.SUBITEM_O32 IS NULL) > 0 THEN
                -- SUBSTRING_INDEX(
                    -- GROUP_CONCAT(CASE WHEN d.SUBITEM_O32 IS NULL THEN tokens.token END ORDER BY tokens.ord SEPARATOR ','),
                    -- ',', 1)
            -- ELSE GROUP_CONCAT(d.SUBITEM_O32 ORDER BY tokens.ord SEPARATOR ',')
        -- END
        -- FROM tokens
        -- LEFT JOIN a8trd_qy_bak.SYS_DICTVALUE_CVT d
            -- ON d.DICTITEM = '890000' AND d.SUBITEM = tokens.token
        -- WHERE tokens.ord > 0 AND tokens.token IS NOT NULL AND tokens.token <> ''
    -- ), 128) AS VC_PERMIT_MARKET,
    -- LEFT((
        -- WITH RECURSIVE tokens (ord, rest, token) AS (
            -- SELECT 0, CONCAT(TRIM(b.PERMIT_INS_CLASS), ','), CAST(NULL AS CHAR(1024))
            -- UNION ALL
            -- SELECT ord + 1,
                   -- SUBSTRING(rest, LOCATE(',', rest) + 1),
                   -- TRIM(SUBSTRING(rest, 1, LOCATE(',', rest) - 1))
            -- FROM tokens
            -- WHERE rest IS NOT NULL AND rest <> '' AND LOCATE(',', rest) > 0 AND ord < 1000
        -- )
        -- SELECT CASE
            -- WHEN COUNT(*) = 0 THEN NULL
            -- WHEN SUM(d.SUBITEM_O32 IS NULL) > 0 THEN
                -- SUBSTRING_INDEX(
                    -- GROUP_CONCAT(CASE WHEN d.SUBITEM_O32 IS NULL THEN tokens.token END ORDER BY tokens.ord SEPARATOR ','),
                    -- ',', 1)
            -- ELSE GROUP_CONCAT(d.SUBITEM_O32 ORDER BY tokens.ord SEPARATOR ',')
        -- END
        -- FROM tokens
        -- LEFT JOIN a8trd_qy_bak.SYS_DICTVALUE_CVT d
            -- ON d.DICTITEM = '890097' AND d.SUBITEM = tokens.token
        -- WHERE tokens.ord > 0 AND tokens.token IS NOT NULL AND tokens.token <> ''
    -- ), 512) AS VC_PERMIT_BUSIN_CLASS,
    0 AS L_EXPONENT_ID,
    ' ' AS C_INVEST_TYPE_PA,
    '0' AS C_APPEND_ENTRUST,
    '0' AS C_APPEND_ENTRUST_QH,
    ' ' AS VC_WS_TRADELEVEL,
    ' ' AS VC_WX_TRADELEVEL,
    ' ' AS VC_APPLY_BUSIN_CLASS,
    '1' AS C_FAIR_TRADE,
    -- 0 AS L_BID_COMBI_ID,
    -- 0 AS L_BAIL_COMBI_ID,
    -- ' ' AS VC_TIMESTAMP,
    -- ' ' AS C_ASSET_TYPE,
    ' ' AS VC_OTC_FUND_ACCOUNT,
    ' ' AS VC_OTC_PARTICIPANT_CODE,
    '-1' AS VC_STORMCOMPANY_IDS,
    '-1' AS VC_STRATEGY_NAME
FROM a8trd_qy_bak.OMC_COMBLINKPROJECT a
JOIN a8trd_qy_bak.OMC_COMB b ON a.comb_id = b.comb_id;

-- 验证报错与数据差异记录（2026-11-02；保留 2026-10-30 首次发现的问题）
-- 1. 数据量差异：源表 OMC_COMB 有 776 行，插入查询返回 772 行，少 4 行；无 MySQL 执行报错。
-- 位置：OMC_COMBLINKPROJECT a JOIN OMC_COMB b ON a.COMB_ID = b.COMB_ID。
-- 原因：COMB_ID 为 10006、10008、10009、10013 的组合没有对应的 OMC_COMBLINKPROJECT 关联记录。
-- 处理：保留同名视图的内连接规则，未擅自补造关联；2026-11-02 重验临时表插入 772 行，772 个主键互不重复，0 条警告。
-- 2. 字典数据缺口：SYS_DICTVALUE_CVT 中 DICTITEM 为 889004、890058、890000、890097、890057、890056、890055 的映射均为 0 行；无 MySQL 执行报错。
-- 报错点：VC_STOCKTYPE_RIGHT、VC_ENTRDIRE_RIGHT、VC_PERMIT_MARKET、VC_PERMIT_BUSIN_CLASS 的多值转换，以及 C_COMBI_STATUS、C_COMBI_CLASS、C_INVEST_TYPE 的单值转换。
-- 原因：四个多值源字段在插入结果中分别有 309、16、593、46 行非空，但当前字典的 DICTITEM 和 DICTITEM_O32 均没有这些编码的映射；按 Oracle 函数原逻辑，多值输入会返回首个无法映射的非空 token，单值输入回退为源编码。
-- 处理：单值转换改用数据库中已创建的 a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM；多值转换保留查询内的 MySQL 表达式。2026-11-02 临时表重验通过；未凭猜测补造映射，正式迁移前需核实字典配置和结果编码。
-- 3. 字段长度与分类丢失：无 MySQL 执行报错；目标列 o32_trade.TCOMBI.C_INVEST_TYPE 长度为 1，查询表达式 LEFT(a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890055', b.PERMIT_FNC_TOOL_CLASS), 1)。
-- 原因：映射字典 890055 为 0 行；源 PERMIT_FNC_TOOL_CLASS 的 758 行为 01、14 行为 03，772 行都超过目标长度，截位后两类均变成 0。
-- 处理：按目标最大字符长度截位，2026-11-02 临时表重验插入 772 行、0 条警告，C_INVEST_TYPE 全部为 0；该截位无法保留 01 与 03 的差异，已暂停 TRUNCATE，待确认业务映射或目标字段方案。
-- 4. 已创建函数的语义差异：无 MySQL 执行报错。a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEMS 当前定义与单值函数相同，没有逐项拆分逗号串；样例入参 'A,B' 返回 'A,B'，而原 Oracle 多值函数在无映射时返回首个无效 token 'A'。
-- 报错点：VC_STOCKTYPE_RIGHT、VC_ENTRDIRE_RIGHT、VC_PERMIT_MARKET、VC_PERMIT_BUSIN_CLASS 的四处多值字典转换。
-- 处理：没有直接调用该已创建但语义不符的函数，保留按原 Oracle 逻辑写出的 MySQL 查询表达式；完整临时表插入 772 行、0 条警告。
-- 验证时未执行真实目标表的 TRUNCATE 或 INSERT；真实目标表未清空、未插入。
-- 5. 2026-11-04 复验（无 MySQL 执行报错，SQLSTATE/错误码不适用）：TCOMBI 的目标结构和本脚本均无 VC_INTER_CODE，也不调用 F_GET_INTERCODE_BY_SCR_CODE，故此次内码函数修改不影响本表。主源 OMC_COMB 为 785 行，按原视图内连接得到 781 行；未关联的 COMB_ID 仍为 10006、10008、10009、10013。完整 INSERT EXPLAIN 通过，同结构临时表插入 781 行、0 条警告，已回滚并删除，真实目标表未修改。
-- 6. 旧备注 2、3 的当前状态（无 MySQL 执行报错）：字典 890055 已装载 8 行，C_INVEST_TYPE 的源 01 共 767 行映射为 1、源 03 共 14 行映射为 3，原先全部截成 0 的问题已解决。字典 890057、890056、890058、890097 仍为 0 行；C_COMBI_STATUS 的源 1/2/3、C_COMBI_CLASS 的源 1 当前直接回退为同码，VC_ENTRDIRE_RIGHT 的 16 行和 VC_PERMIT_BUSIN_CLASS 的 46 行非空源值仍缺少 O32 字典映射，需核对业务编码含义。
