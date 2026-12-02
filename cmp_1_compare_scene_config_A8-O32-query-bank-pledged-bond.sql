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

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-query-bank-pledged-bond');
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
      'A8-O32-query-bank-pledged-bond',
      '银行间质押券对应合约',
      'A8',
      'BEX',
      'A8',
      '/api/queryBankPledgedBond',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      'SELECT
	l_Hg_Date,
	l_Serial_No,
	l_fund_id,
	vc_fund_name,
	vc_combi_name,
	CASE
		WHEN c_entrust_direction = ''5'' THEN ''3R''
		WHEN c_entrust_direction = ''5'' THEN ''3Q''
		WHEN c_entrust_direction = ''15'' THEN ''0i''
		WHEN c_entrust_direction = ''16'' THEN ''0j''
		ELSE ''''
	END c_entrust_direction,
	vc_entrustdir_name,
	vc_report_code,
	vc_stock_name,
	en_cur_ratio,
	En_Ratio,
	l_Mortagage_Amount,
	vc_combi_no,
	L_SETTLE_DATE,
	VC_DEAL_NO,
	c_stock_type,
	c_trustee,
	l_trade_rival_no,
	EN_RATE,
	C_INVEST_TYPE,
	l_fund_id_zy,
	l_basecombi_id_zy,
	L_MORTAGAGE_BALANCE,
	en_deal_balance,
	VC_INTER_CODE
FROM
	(
	SELECT
		/*+ all_rows */
		a.l_hg_date,
		a.l_serial_no,
		a.l_fund_id,
		a.c_market_no,
		f.vc_fund_name,
		e.vc_combi_no,
		e.vc_combi_name,
		a.c_entrust_direction,
		g.vc_entrustdir_name,
		c.l_fund_id_zy,
		c.l_basecombi_id_zy,
		CONCAT(
			da.VC_REPORT_CODE,
			CASE a.c_market_no
				WHEN ''6'' THEN ''.OF''
				WHEN ''5'' THEN ''.IB''
				WHEN ''2'' THEN ''.SZ''
				WHEN ''1'' THEN ''.SH''
				WHEN ''3'' THEN ''.SHFE''
				WHEN ''4'' THEN ''.CZCE''
				WHEN ''7'' THEN ''.CFE''
				WHEN ''9'' THEN ''.DCE''
				WHEN ''i'' THEN ''.GQS''
				WHEN ''j'' THEN ''.OC''
				WHEN ''k'' THEN ''.INE''
				WHEN ''n'' THEN ''.HKSC''
				WHEN ''o'' THEN ''.SZN''
				WHEN ''r'' THEN ''.BJ''
				ELSE ''''
			END
		) vc_report_code,
		da.vc_stock_name,
		nvl(nvl(tb.l_trade_rival_no, a.l_rival_id), 0) l_trade_rival_no,
		db.c_trustee,
		CASE
			WHEN a.c_stock_type = ''8'' THEN nvl(c.en_ratio, 0)
			ELSE 0
		END en_ratio,
		nvl(c.l_mortagage_amount, 0) l_mortagage_amount,
		nvl(c.l_mortagage_amount, 0) * CASE
			WHEN a.c_stock_type = ''8'' THEN nvl(c.en_ratio, 0) * nvl(db.en_face_price, 0) / 100
			ELSE 100
		END l_mortagage_balance,
		a.en_deal_balance AS en_deal_balance,
		-- 新增
		a.l_settle_date,
		--购回交割日期
		nvl(nvl(tb.vc_deal_no, a.vc_deal_no), 0) vc_deal_no,
		--成交编号
		a.c_stock_type,
		c.C_INVEST_TYPE,
		nvl(tb.EN_RATE, a.EN_DEAL_PRICE) EN_RATE,
		0 en_cur_ratio,
		c.vc_inter_code
	FROM
		thgregister a,
		(
		SELECT
			a.l_date,
			a.l_serial_no,
			a.en_ratio,
			a.l_mortagage_amount,
			a.vc_inter_code,
			a.C_INVEST_TYPE,
			a.c_bail_type,
			a.l_fund_id l_fund_id_zy,
			a.l_basecombi_id l_basecombi_id_zy
		FROM
			thgmortagage a
	UNION ALL
		SELECT
			b.l_date,
			b.l_serial_no,
			b.en_ratio,
			b.l_mortagage_amount,
			b.vc_inter_code,
			b.C_INVEST_TYPE,
			b.c_bail_type,
			0 l_fund_id_zy,
			0 l_basecombi_id_zy
		FROM
			tzhchgmortagage b) c,
		tstockinfo da,
		tbondproperty db,
		tcombi e,
		tfundinfo f,
		tentrustdirection g,
		(
		SELECT
			DISTINCT tg.l_fund_id
		FROM
			taccountgroup tm,
			tgroupfundcombi tg
		WHERE
			tm.l_group_id = tg.l_group_id
		GROUP BY
			tg.l_fund_id) tm,
		(
		SELECT
			a.l_date,
			a.l_entrust_serial_no,
			a.vc_deal_no,
			a.l_trade_rival_no,
			a.en_rate
		FROM
			tbankrealdeal a
		WHERE
			a.c_entrust_direction IN (''5'', ''6'', ''?'', ''-'')
				AND a.c_cancel_flag = ''0'') tb
	WHERE
		a.l_serial_no = c.l_serial_no(+)
		AND a.l_hg_date = c.l_date(+)
		AND a.l_basecombi_id = e.l_combi_id
		AND a.l_fund_id = f.l_fund_id
		AND a.c_entrust_direction = g.c_entrust_direction
		AND a.c_market_no = g.c_market_no
		AND a.c_market_no = ''5''
		AND e.c_combi_status NOT IN (''2'', ''3'')
		AND a.c_stock_type IN (''I'', ''8'')
		AND nvl(a.c_status, ''0'') = ''0''
		AND c.vc_inter_code = da.vc_inter_code(+)
		AND c.vc_inter_code = db.vc_inter_code(+)
		AND c.c_bail_type IN (''1'', ''2'')
		AND a.l_hg_date = tb.l_date(+)
		AND a.l_entrust_serial_no = tb.l_entrust_serial_no(+)
		AND a.l_fund_id = tm.l_fund_id(+)
		AND a.l_redeem_lawdate >= sf_init_date()
		AND a.l_redeem_liquidate > sf_init_date()
		AND a.c_entrust_direction IN (''5'', ''6'')
		AND (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_fund_id = a.l_fund_id
			AND TOPFUNDRIGHT.c_layer = ''1''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
UNION ALL
	SELECT
		a.l_hg_date,
		a.l_serial_no,
		a.l_fund_id,
		a.c_market_no,
		f.vc_fund_name,
		e.vc_combi_no,
		e.vc_combi_name,
		a.c_entrust_direction,
		g.vc_entrustdir_name,
		c.l_fund_id_zy,
		c.l_basecombi_id_zy,
		CONCAT(
			da.VC_REPORT_CODE,
			CASE a.c_market_no
				WHEN ''6'' THEN ''.OF''
				WHEN ''5'' THEN ''.IB''
				WHEN ''2'' THEN ''.SZ''
				WHEN ''1'' THEN ''.SH''
				WHEN ''3'' THEN ''.SHFE''
				WHEN ''4'' THEN ''.CZCE''
				WHEN ''7'' THEN ''.CFE''
				WHEN ''9'' THEN ''.DCE''
				WHEN ''i'' THEN ''.GQS''
				WHEN ''j'' THEN ''.OC''
				WHEN ''k'' THEN ''.INE''
				WHEN ''n'' THEN ''.HKSC''
				WHEN ''o'' THEN ''.SZN''
				WHEN ''r'' THEN ''.BJ''
				ELSE ''''
			END
		) vc_report_code,
		da.vc_stock_name,
		nvl(hr.l_rival_id, 0) l_trade_rival_no,
		db.c_trustee,
		CASE
			WHEN a.c_stock_type = ''8'' THEN nvl(c.en_ratio, 0)
			ELSE 0
		END en_ratio,
		nvl(c.l_mortagage_amount, 0) l_mortagage_amount,
		nvl(c.l_mortagage_amount, 0) * CASE
			WHEN a.c_stock_type = ''8'' THEN nvl(c.en_ratio, 0) * nvl(db.en_face_price, 0) / 100
			ELSE 100
		END l_mortagage_balance,
		a.en_deal_balance AS en_deal_balance,
		-- 新增
		a.l_settle_date,
		--购回交割日期
		nvl(hr.vc_deal_no, 0) vc_deal_no,
		--成交编号
		a.c_stock_type,
		c.C_INVEST_TYPE,
		hr.EN_DEAL_PRICE EN_RATE,
		0 en_cur_ratio,
		c.vc_inter_code
	FROM
		thishgregister a,
		(
		SELECT
			a.l_date,
			a.l_serial_no,
			a.en_ratio,
			a.l_mortagage_amount,
			a.vc_inter_code,
			a.C_INVEST_TYPE,
			a.c_bail_type,
			a.l_fund_id l_fund_id_zy,
			a.l_basecombi_id l_basecombi_id_zy
		FROM
			thishgmortagage a
	UNION ALL
		SELECT
			b.l_date,
			b.l_serial_no,
			b.en_ratio,
			b.l_mortagage_amount,
			b.vc_inter_code,
			b.C_INVEST_TYPE,
			b.c_bail_type,
			0 l_fund_id_zy,
			0 l_basecombi_id_zy
		FROM
			tzhchgmortagage b) c,
		thisstockinfo da,
		thisbondproperty db,
		tcombi e,
		tfundinfo f,
		tentrustdirection g,
		(
		SELECT
			DISTINCT tg.l_fund_id
		FROM
			taccountgroup tm,
			tgroupfundcombi tg
		WHERE
			tm.l_group_id = tg.l_group_id
		GROUP BY
			tg.l_fund_id) tm,
		thgregister hr
	WHERE
		a.l_serial_no = c.l_serial_no(+)
		AND a.l_hg_date = c.l_date(+)
		AND a.l_basecombi_id = e.l_combi_id
		AND a.l_fund_id = f.l_fund_id
		AND a.c_entrust_direction = g.c_entrust_direction
		AND a.c_market_no = g.c_market_no
		AND a.c_market_no = ''5''
		AND e.c_combi_status NOT IN (''2'', ''3'')
		AND a.c_stock_type IN (''I'', ''8'')
		AND nvl(a.c_status, ''0'') = ''0''
		AND c.vc_inter_code = da.vc_inter_code(+)
		AND c.l_date = da.l_date(+)
		AND c.vc_inter_code = db.vc_inter_code(+)
		AND c.l_date = db.l_date(+)
		AND c.c_bail_type IN (''1'', ''2'')
		AND a.l_hg_date = hr.l_hg_date(+)
		AND a.l_serial_no = hr.l_serial_no(+)
		AND a.l_fund_id = tm.l_fund_id(+)
		AND a.l_redeem_lawdate >= sf_init_date()
		AND a.l_redeem_liquidate > sf_init_date()
		AND a.c_entrust_direction IN (''5'', ''6'')
		AND (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_fund_id = a.l_fund_id
			AND TOPFUNDRIGHT.c_layer = ''1''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0 
)
WHERE
	1 = 1
      ',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-query-bank-pledged-bond');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-query-bank-pledged-bond', 1, '成交日期', 'Y', 'matchdate', NULL, 'L_HG_DATE');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-query-bank-pledged-bond', 2, '产品编号', 'Y', 'product_id', NULL, 'L_FUND_ID');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-query-bank-pledged-bond');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 1, '回购利率(%)', 'N', 'BB_INTRRATE', 'EN_RATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 2, '买卖类别', 'N', 'BSFLAG', 'C_ENTRUST_DIRECTION', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 3, '组合编号', 'N', 'COMB_ID', 'L_BASECOMBI_ID_ZY', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 4, '成交金额', 'N', 'CONTRACT_AMT', 'EN_DEAL_BALANCE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 5, '到期日期', 'N', 'DUE_TRD_DATE', 'L_SETTLE_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 6, '投资类型', 'N', 'FNC_TOOL_CLASS', 'C_INVEST_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 7, '成交日期', 'Y', 'MATCHDATE', 'L_HG_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 8, '成交序号', 'Y', 'MATCHSNO', 'L_SERIAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 9, '成交编号', 'N', 'MATCH_CODE', 'VC_DEAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 10, '质押券折算比例(%)', 'N', 'PLEDGED_BONDS_RATE', 'EN_RATIO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 11, '质押券代码', 'Y', 'PLEDGED_BOND_STK_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 12, '质押数量', 'N', 'PLEDGE_QTY', 'L_MORTAGAGE_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 13, '产品编号', 'N', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-query-bank-pledged-bond', 14, '交易对手', 'N', 'RIVAL_ID', 'L_TRADE_RIVAL_NO', NULL, NULL, NULL);
