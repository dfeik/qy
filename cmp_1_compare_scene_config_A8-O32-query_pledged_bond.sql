-- ============================================================
-- MySQL 版本（由 Oracle 版本自动转换）
-- 原文件: cmp_1_compare_scene_config_A8-O32-query-bank-pledged-bond.sql
-- 转换内容:
--   1. TO_CLOB(q'[...]') -> MySQL 字符串 / CONCAT()
--   2. 元数据表(ICC_COMPARE_*)添加前缀: 
--   3. A8业务表(OMS_/OMC_开头)添加前缀: 
--   4. O32业务表保持不变（Oracle库执行）
-- 编码: UTF-8
-- ============================================================

-- ICC 数据迁移核对工具：O32/A8 场景配置脚本
-- 说明：本脚本初始化 回购合约查询 场景配置。

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-query-pledged-bond');
INSERT INTO ICC_COMPARE_SCENE_CONFIG (
      SCENE_CODE,
      SCENE_NAME,
      SOURCE_SYSTEM,
      SOURCE_TYPE,
      SOURCE_DATASOURCE,
      SOURCE_RESULT_SOURCE,
      SOURCE_INPUT_PARAM_PROCESSOR,
      SOURCE_OUTPUT_RESULT_PROCESSOR,
      TARGET_SYSTEM,
      TARGET_TYPE,
      TARGET_DATASOURCE,
      TARGET_RESULT_SOURCE,
      TARGET_INPUT_PARAM_PROCESSOR,
      TARGET_OUTPUT_RESULT_PROCESSOR,
      ENABLED_FLAG
  ) VALUES (
      'A8-O32-query-pledged-bond',
      '回购合约查询质押券查询',
      'A8',
      'BEX',
      'A8',
      '/api/queryPledgedBond',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      '
      SELECT
	CASE
		WHEN sum(l_impawnSTD_amount) OVER(PARTITION BY l_date, l_fund_id) = 0 THEN 0
		ELSE l_impawnSTD_amount * 100 /(sum(l_impawnSTD_amount) OVER(PARTITION BY l_date, l_fund_id))
	END l_STD_amount_rate,
	C_INSIDE_APPRAISE,
	C_INVEST_TYPE,
	(CASE
		WHEN C_MARKET_NO= ''1'' THEN ''001''
		WHEN C_MARKET_NO= ''2'' THEN ''002''
		WHEN C_MARKET_NO= ''3'' THEN ''011''
		WHEN C_MARKET_NO= ''4'' THEN ''009''
		WHEN C_MARKET_NO= ''5'' THEN ''003''
		WHEN C_MARKET_NO= ''6'' THEN ''004''
		WHEN C_MARKET_NO= ''7'' THEN ''007''
		WHEN C_MARKET_NO= ''9'' THEN ''010''
		WHEN C_MARKET_NO= ''j'' THEN ''006''
		WHEN C_MARKET_NO= ''k'' THEN ''012''
		WHEN C_MARKET_NO= ''n'' THEN ''015''
		WHEN C_MARKET_NO= ''o'' THEN ''016''
		WHEN C_MARKET_NO= ''r'' THEN ''018''
		ELSE ''001''
	END) C_MARKET_NO,
	C_OUTER_APPRAISE,
	C_STOP_FLAG,
	EN_YESTERDAY_CLOSE_PRICE,
	ISSOUR_OUTER_APPRAISE,
	ISSUER_INSIDE_APPRAISE,
	EN_CURR_FACE_PRICE,
	L_AMOUNT,
	L_ASSET_ID,
	L_BASECOMBI_ID,
	L_DATE,
	L_ENABLESTD_AMOUNT,
	L_ENABLETOTAL_AMOUNT,
	L_ENABLE_AMOUNT,
	L_FUND_ID,
	L_IMPAWNSTD_AMOUNT,
	L_IMPAWN_AMOUNT,
	L_RATIO,
	L_T0_USABLE_AMOUNT,
	VC_ASSET_NAME,
	VC_ASSET_NO,
	VC_BIND_SEAT,
	VC_COMBI_NAME,
	VC_COMBI_NO,
	VC_FROZEN_CODE,
	VC_FUND_NAME,
	VC_INTER_CODE,
	VC_ISSUER_NAME,
	VC_REPORT_CODE,
	VC_STOCKHOLDER_ID,
	VC_STOCK_NAME,
	VC_STOCKTYPE_NAME,
	ZYSZ,
	c_asset_class,
	c_stock_type,
	l_tobesold_amount,
	VC_FUND_MANAGERS,
	L_END_DATE
FROM
	(
	SELECT
		/*+ #HINT#150# */
		min(b.c_asset_class) C_ASSET_CLASS,
		min(tb.C_INSIDE_APPRAISE) C_INSIDE_APPRAISE,
		a.C_INVEST_TYPE C_INVEST_TYPE,
		(CASE
			WHEN count(DISTINCT a.l_fund_id) = 1 THEN min(a.c_market_no)
			ELSE ''-1''
		END) C_MARKET_NO,
		min(tb.c_outer_appraise) C_OUTER_APPRAISE,
		min(b.c_stock_type) C_STOCK_TYPE,
		min(b.c_stop_flag) C_STOP_FLAG,
		min(b.EN_FACE_VALUES) EN_CURR_FACE_PRICE,
		(CASE
			WHEN count(DISTINCT b.vc_inter_code) = 1 THEN min(b.EN_YESTERDAY_CLOSE_PRICE)
			ELSE -1
		END) EN_YESTERDAY_CLOSE_PRICE,
		min(t.c_outer_appraise) ISSOUR_OUTER_APPRAISE,
		min(t.c_inside_appraise) ISSUER_INSIDE_APPRAISE,
		sum( nvl((CASE WHEN a.c_position_flag IN(''i'', ''f'') THEN -1 ELSE 1 END) * a.l_current_amount, 0)) L_AMOUNT,
		(CASE
			WHEN count(DISTINCT h.l_fund_id) = 1 THEN min(h.l_asset_id)
			ELSE -1
		END) L_ASSET_ID,
		(CASE
			WHEN count(DISTINCT a.l_basecombi_id) = 1 THEN min(a.l_basecombi_id)
			ELSE -1
		END) L_BASECOMBI_ID,
		to_char(a.l_date) L_DATE,
		(greatest(sum(nvl((CASE WHEN a.c_position_flag IN(''i'') THEN -1 WHEN a.c_position_flag IN(''f'') THEN 0 ELSE 1 END) * a.l_current_amount - a.l_frozen_amount + a.l_unfrozen_amount, 0) *
            decode(b.c_asset_class, ''3'', nvl2(tb.en_curr_face_price, tb.en_curr_face_price / 100, b.en_face_values / 100), 1))
            - sum(nvl(a.l_buy_amount, 0) * decode(b.c_asset_class, ''3'', nvl2(tb.en_curr_face_price, tb.en_curr_face_price / 100, b.en_face_values / 100), 1)), 0) * min(nvl(d.l_ratio, 100) * CASE WHEN nvl(tfc.vc_value, ''1'') = ''0''
 THEN 1 WHEN nvl(sh.EN_AGAIN_COEFFICIENT, 0) != 0 THEN sh.EN_AGAIN_COEFFICIENT ELSE CASE WHEN a.C_MARKET_NO = ''1'' THEN
 nvl((SELECT to_number(nvl(a.vc_value, 100)) FROM tsysparameter a WHERE a.l_serial_no = 20305), 100) / 100
 ELSE nvl((SELECT to_number(nvl(a.vc_value, 100)) FROM tsysparameter a WHERE a.l_serial_no = 61429), 100) / 100 END END) / 100) L_ENABLESTD_AMOUNT,
		sum(nvl(a.en_current_impawn_amount + a.en_impawn_amount - a.en_return_amount, 0) +
     nvl((CASE WHEN a.c_position_flag IN(''i'') THEN -1 WHEN a.c_position_flag IN(''f'') THEN 0 ELSE 1 END) * a.l_current_amount - a.l_frozen_amount + a.l_unfrozen_amount, 0)) L_ENABLETOTAL_AMOUNT,
		greatest(sum(nvl((CASE WHEN a.c_position_flag IN(''i'') THEN -1 WHEN a.c_position_flag IN(''f'') THEN 0 ELSE 1 END) * a.l_current_amount - a.l_frozen_amount + a.l_unfrozen_amount, 0))
			- sum(nvl(a.l_buy_amount, 0)), 0) L_ENABLE_AMOUNT,
		max(tb.L_END_DATE) L_END_DATE,
		(CASE
			WHEN count(DISTINCT a.l_fund_id) = 1 THEN min(a.l_fund_id)
			ELSE -1
		END) L_FUND_ID,
		(sum(nvl(a.en_current_impawn_amount + a.en_impawn_amount - a.en_return_amount, 0) * decode(b.c_asset_class, ''3'', nvl2(tb.en_curr_face_price, tb.en_curr_face_price / 100, b.en_face_values / 100), 1)) * min(nvl(d.l_ratio, 100) * CASE WHEN nvl(tfc.vc_value, ''1'') = ''0'' 
 THEN 1 WHEN nvl(sh.EN_AGAIN_COEFFICIENT, 0) != 0 THEN sh.EN_AGAIN_COEFFICIENT ELSE CASE WHEN a.C_MARKET_NO = ''1'' THEN
 nvl((SELECT to_number(nvl(a.vc_value, 100)) FROM tsysparameter a WHERE a.l_serial_no = 20305), 100) / 100
 ELSE nvl((SELECT to_number(nvl(a.vc_value, 100)) FROM tsysparameter a WHERE a.l_serial_no = 61429), 100) / 100 END END) / 100) L_IMPAWNSTD_AMOUNT,
		sum(nvl(a.en_current_impawn_amount + a.en_impawn_amount - a.en_return_amount, 0)) L_IMPAWN_AMOUNT,
		(CASE
			WHEN count(DISTINCT d.vc_inter_code) = 1 THEN min(nvl(d.l_ratio, 100) * CASE WHEN nvl(tfc.vc_value, ''1'') = ''0'' 
 THEN 1 WHEN nvl(sh.EN_AGAIN_COEFFICIENT, 0) != 0 THEN sh.EN_AGAIN_COEFFICIENT ELSE CASE WHEN a.C_MARKET_NO = ''1'' THEN
 nvl((SELECT to_number(nvl(a.vc_value, 100)) FROM tsysparameter a WHERE a.l_serial_no = 20305), 100) / 100
 ELSE nvl((SELECT to_number(nvl(a.vc_value, 100)) FROM tsysparameter a WHERE a.l_serial_no = 61429), 100) / 100 END END)
			ELSE -1
		END) L_RATIO,
		0 L_STD_AMOUNT_RATE,
		0 L_T0_USABLE_AMOUNT,
		0 L_TOBESOLD_AMOUNT,
		(CASE
			WHEN count(DISTINCT h.l_fund_id) = 1 THEN min(h.vc_asset_name)
			ELSE ''-1''
		END) VC_ASSET_NAME,
		min(h.vc_asset_no) VC_ASSET_NO,
		(CASE
			WHEN count(DISTINCT a.vc_bind_seat) = 1 THEN min(a.vc_bind_seat)
			ELSE ''-1''
		END) VC_BIND_SEAT,
		(CASE
			WHEN count(DISTINCT e.l_combi_id) = 1 THEN min(e.vc_combi_name)
			ELSE ''-1''
		END) VC_COMBI_NAME,
		(CASE
			WHEN count(DISTINCT e.vc_combi_no) = 1 THEN min(e.vc_combi_no)
			ELSE ''-1''
		END) VC_COMBI_NO,
		c.vc_report_code VC_FROZEN_CODE,
		CASE
			WHEN count(DISTINCT nvl(f.vc_fund_managers, ''-1'')) = 1 THEN min(f.vc_fund_managers)
			ELSE ''-1''
		END VC_FUND_MANAGERS,
		(CASE
			WHEN count(DISTINCT f.l_fund_id) = 1 THEN min(f.vc_fund_name)
			ELSE ''-1''
		END) VC_FUND_NAME,
		min(b.vc_inter_code) VC_INTER_CODE,
		min(t.vc_issuer_name) VC_ISSUER_NAME,
		b.vc_report_code VC_REPORT_CODE,
		(CASE
			WHEN count(DISTINCT a.VC_STOCKHOLDER_ID) = 1 THEN min(a.vc_stockholder_id)
			ELSE ''-1''
		END) VC_STOCKHOLDER_ID,
		(CASE
			WHEN count(DISTINCT b.vc_inter_code) = 1 THEN min(k.VC_STOCKTYPE_NAME)
			ELSE ''-1''
		END) VC_STOCKTYPE_NAME,
		(CASE
			WHEN count(DISTINCT b.vc_inter_code) = 1 THEN min(b.vc_stock_name)
			ELSE ''-1''
		END) VC_STOCK_NAME,
		round((nvl(min(b.EN_YESTERDAY_CLOSE_PRICE), 0) * sum(nvl(a.en_current_impawn_amount + a.en_impawn_amount - a.en_return_amount, 0))), 2) ZYSZ /*From_Begin*/
	FROM
		tunitstock a,
		tstockinfo b,
		tstockinfo c ,
		tfundparameterconfig tfc,
		thgratio d,
		TCOMBI e,
		TFUNDINFO f,
		TASSET h,
		tbondproperty tb,
		TSTOCKHOLDER sh,
		TSTOCKTYPE k,
		TISSUER t
	WHERE
		a.vc_inter_code = b.vc_inter_code
		AND b.vc_frozen_code = c.vc_inter_code
		AND c.c_stock_type IN (''x'', ''A'')
		AND a.l_fund_id = tfc.l_fund_id(+)
		AND tfc.l_serial_no(+) = 1082
		AND b.vc_inter_code = d.vc_inter_code
		AND d.c_parameter_type = ''4''
		AND a.l_basecombi_id = e.l_combi_id
		AND a.l_fund_id = f.l_fund_id
		AND e.l_asset_id = h.l_asset_id
		AND a.vc_inter_code = tb.vc_inter_code(+)
		AND a.VC_STOCKHOLDER_ID = sh.VC_STOCKHOLDER_ID
		AND a.C_MARKET_NO = sh.C_MARKET_NO
		AND b.C_STOCK_TYPE = k.C_STOCK_TYPE
		AND b.C_MARKET_NO = k.C_MARKET_NO
		AND b.l_company_id = t.l_issuer_id(+)
		AND e.c_combi_status NOT IN (''2'', ''3'')
		AND (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_basecombi_id = a.l_basecombi_id
			AND TOPFUNDRIGHT.c_layer = ''3''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
		AND EXISTS (
		SELECT
			1
		FROM
			toperator
		WHERE
			toperator.L_OPERATOR_NO = 1000
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || b.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )/*Group_Begin*/
	GROUP BY
		a.l_date,
		a.l_fund_id,
		a.l_basecombi_id,
		a.vc_stockholder_id,
		a.vc_bind_seat,
		b.vc_report_code,
		c.vc_report_code,
		a.C_INVEST_TYPE
	HAVING
		sum(nvl((CASE WHEN a.c_position_flag IN (''i'', ''f'') THEN -1 ELSE 1 END) * a.l_current_amount, 0))>0 )
WHERE
	1 = 1
	AND rownum <= 150000
      ',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-query-pledged-bond');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-query-pledged-bond', 1, '交易日期', 'Y', 'BUSIDATE', NULL, 'L_DATE');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-query-pledged-bond', 2, '产品编号', 'Y', 'product_id', NULL, 'L_FUND_ID');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-query-pledged-bond');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 1, '已质押数量', 'N', 'ALREADY_IMPAW_QTY', 'L_IMPAWN_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 2, '已转标准券数量', 'N', 'ALREADY_TO_STD_QTY', 'L_IMPAWNSTD_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 3, '交易日期', 'Y', 'BUSIDATE', 'L_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 4, '组合编号', 'Y', 'COMB_ID', 'L_BASECOMBI_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 5, '可质押数量', 'N', 'MAY_IMPAW_QTY', 'L_ENABLE_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 6, '可质押总量', 'N', 'MAY_IMPAW_TOTAL_QTY', 'L_ENABLETOTAL_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 7, '可转标准券数量', 'N', 'MAY_TO_STD_QTY', 'L_ENABLESTD_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 8, '市场', 'Y', 'MKT_CODE', 'C_MARKET_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 9, '资产单元编号', 'Y', 'PROJECT_ID', 'L_ASSET_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 10, '债券代码', 'Y', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 11, '席位号', 'Y', 'SEAT_NO', 'VC_BIND_SEAT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 12, '股东代码', 'Y', 'SECUID', 'VC_STOCKHOLDER_ID', NULL, 'SUB_BEFORE(SECUID,"_")', NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-pledged-bond', 13, '折算比率(%)', 'N', 'STD_BOND_CONV_RATE', 'L_RATIO', NULL, NULL, NULL);
