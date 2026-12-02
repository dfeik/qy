-- ============================================================
-- MySQL 版本（由 Oracle 版本自动转换）
-- 原文件: cmp_1_compare_scene_config_A8-O32-contract.sql
-- 转换内容:
--   1. TO_CLOB(q'[...]') -> MySQL 字符串 / CONCAT()
--   2. 元数据表(ICC_COMPARE_*)添加前缀: 
--   3. A8业务表(OMS_/OMC_开头)添加前缀: 
--   4. O32业务表保持不变（Oracle库执行）
-- 编码: UTF-8
-- ============================================================

-- ICC 数据迁移核对工具：O32/A8 场景配置脚本
-- 说明：本脚本初始化 回购合约查询 场景配置。

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-contract');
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
      'A8-O32-contract',
      '回购合约查询',
      'A8',
      'BEX',
      'A8',
      '/api/queryBuyBackContract',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      CONCAT('
	  SELECT
	rownum l_id,
	x.*
FROM
	( WITH Tbankrealdeal_Tmp AS (
	SELECT
		Tb.l_Date,
		Tb.l_Daily_Instruction_No,
		tb.l_serial_no,
		Min(Nvl(Tb.l_Settle_Speed, 0)) l_Settle_Speed,
		Decode(Tb.c_Entrust_Direction, ''4'', ''1'', ''2'') c_Entrust_Direction,
		Sum(Tb.En_Balance) En_Balance,
		Sum(Tb.En_Fee) En_Fee,
		Min(tb.c_first_settle_type) c_first_settle_type,
		min(tb.c_second_settle_type) c_second_settle_type,
		max(Tb.vc_deal_no) vc_deal_no,
		max(Tb.en_real_ratio) en_real_ratio
	FROM
		Tbankrealdeal Tb
	WHERE
		Tb.c_Cancel_Flag = ''0''
		AND tb.c_busin_class = ''f''
		AND tb.l_date = sf_init_date()
	GROUP BY
		Tb.l_Date,
		tb.l_serial_no,
		Tb.l_Daily_Instruction_No,
		Tb.c_Entrust_Direction
UNION ALL
	SELECT
		Tb.l_Date,
		Tb.l_Daily_Instruction_No,
		tb.l_serial_no,
		Min(Nvl(Tb.l_Settle_Speed, 0)) l_Settle_Speed,
		Decode(Tb.c_Entrust_Direction, ''4'', ''1'', ''2'') c_Entrust_Direction,
		Sum(Tb.En_Balance) En_Balance,
		Sum(Tb.En_Fee) En_Fee,
		Min(tb.c_first_settle_type) c_first_settle_type,
		min(tb.c_second_settle_type) c_second_settle_type,
		max(Tb.vc_deal_no) vc_deal_no,
		max(Tb.en_real_ratio) en_real_ratio
	FROM
		Thisbankrealdeal Tb
	WHERE
		Tb.c_Cancel_Flag = ''0''
		AND tb.c_busin_class = ''f''
	GROUP BY
		Tb.l_Date,
		tb.l_serial_no,
		Tb.l_Daily_Instruction_No,
		Tb.c_Entrust_Direction )
	SELECT
		/*+ all_rows*/
		''0'' flag,
		a.c_trustee,
		to_char(a.l_hg_date) l_hg_date,
		a.l_serial_no,
		a.l_settle_speed,
		to_char(nvl(a.l_redeem_lawdate, 0)) l_redeem_lawdate,
		to_char(nvl(a.l_redeem_liquidate, 0)) l_redeem_liquidate,
		to_char(nvl(a.l_settle_date, 0)) l_settle_date,
		a.l_fund_id,
		e.vc_combi_no,
		d.vc_fund_name,
		d.vc_fund_managers,
		to_char(nvl(a.l_redeal_date, 0)) l_redeal_date,
		h.l_asset_id,
		h.vc_asset_name,
		min(h.vc_asset_no) vc_asset_no,
		e.vc_combi_name,
		CASE
			WHEN a.c_entrust_direction = ''5'' THEN ''3R''
			WHEN a.c_entrust_direction = ''5'' THEN ''3Q''
			WHEN a.c_entrust_direction = ''15'' THEN ''0i''
			ELSE ''0j''
		END c_entrust_direction,
		a.c_market_no AS c_market_no,
		c.vc_report_code,
		min(a.L_REDEEM_DAYS) part,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)* a.l_deal_amount) l_deal_amount,
		decode(sum(a.l_deal_amount), 0, 0, sum(a.en_deal_price * a.l_deal_amount)/ sum(a.l_deal_amount)) en_interest_rate,
		sum(decode(b.c_fund_direction, ''1'', 1,-1)* a.en_deal_balance-a.en_fee) en_net_zj,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)*(a.en_deal_balance + a.en_redeem_interest- nvl((SELECT max(cu.en_occur_balance) FROM TCURRENTS cu WHERE k.vc_deal_no = cu.vc_deal_no AND k.l_fund_id = cu.l_fund_id AND k.l_basecombi_id = cu.l_basecombi_id AND k.c_entrust_direction = cu.c_entrust_direction AND k.vc_inter_code = cu.vc_inter_code AND cu.l_busin_flag = 41708), 0) )) en_ret_zj,
		sum((a.en_deal_balance + a.en_redeem_interest)) en_settle_zj,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)* a.en_redeem_interest-a.en_fee) en_profit,
		Sum(Decode(b.c_Entrust_Direction, ''5'', -1, 1) * a.En_Now_Interest) En_Now_Interest,
		sum(a.en_redeem_interest-a.en_fee - (a.en_deal_balance + a.en_fee)* nvl(nvl(nvl((SELECT max(decode(l_days, 0, 0,(en_year_rate / l_days))) FROM TINTERESTRATE WHERE vc_currency_no = ''CNY'' AND l_rate_type = ''1'' AND l_fund_id = a.l_fund_id AND L_ASSET_ID = h.l_asset_id),(SELECT max(decode(l_days, 0, 0,(en_year_rate / l_days))) FROM TINTERESTRATE WHERE vc_currency_no = ''CNY'' AND l_rate_type = ''1'' AND l_fund_id = a.l_fund_id)), (SELECT max(decode(l_days, 0, 0,(en_year_rate / l_days))) FROM TINTERESTRATE WHERE vc_currency_no = ''CNY'' AND l_rate_type = ''1'' AND l_fund_id = -1)), 0)* decode(a.l_redeem_days, 3, decode(to_number(to_char(to_date(to_char(a.l_date, 99999999), ''yyyymmdd''), ''d'')), 2, 3, 3, 5, 4, 5, 5, 4, 6, 1, a.l_redeem_days), a.l_redeem_days)) en_extra_profit,
		b.vc_entrustdir_name,
		a.l_operator_no,
		a.vc_inter_code,
		c.c_stock_type,
		a.c_redeal_flag,
		c.c_asset_class,
		e.l_combi_id l_basecombi_id,
		max(m.vc_name) vc_rival_name,
		max(m.vc_all_name) vc_rival_all_name,
		max(a.l_rival_id) l_trade_rival_no,
		max(m.L_UPPER_BANK_ID) L_UPPER_BANK_ID,
		max(m.VC_UPPER_BANK_NAME) VC_UPPER_BANK_NAME,
		max(m.C_ORGMASTERORSLAVE) C_ORGMASTERORSLAVE,
		min(b.c_stock_direction) c_stock_direction,
		sf_get_hgrealcodebyday(min(a.L_REDEEM_DAYS), c.c_stock_type, min(sf_get_tradedate(a.L_HG_DATE, a.l_settle_speed, 2, ''5'', a.l_fund_id)), ''5'') vc_real_code,
		round(sum(Decode(b.c_Entrust_Direction, ''5'', -1, 1)* nvl((CASE WHEN a.c_stock_type = ''I'' THEN a.l_busin_amount * (a.en_mature_price-a.en_first_price) ELSE a.en_deal_balance * a.en_deal_price END)*(CASE WHEN a.c_stock_type = ''I'' THEN sf_date_diff(a.l_hg_date, a.l_redeem_liquidate) ELSE sf_date_diff(a.l_hg_date, a.l_redeem_lawdate) END)/(CASE WHEN a.c_stock_type = ''I'' THEN CASE WHEN sf_date_diff(to_number(to_char(to_date(a.l_hg_date, ''yyyymmdd'')+ nvl(a.l_settle_speed, 0), ''yyyymmdd'')), a.l_redeem_liquidate)= 0 THEN 1 ELSE sf_date_diff(to_number(to_char(to_date(a.l_hg_date, ''yyyymmdd'')+ nvl(a.l_settle_speed, 0), ''yyyymmdd'')), a.l_redeem_liquidate) END WHEN a.c_market_no IN (''1'', ''2'') THEN 36000 ELSE 36500 END), 0)), 2) En_Total_Interest,
		min(k.c_first_settle_type) c_first_settle_type,
		min(k.c_second_settle_type) c_second_settle_type,
		decode(min(k.c_busin_class), ''O'', ''买断式回购'', ''质押式回购'') vc_hg_type,
		max(MC.vc_group_names) vc_group_names,
		max(mm.vc_name) vc_masterorg_rival_name,
		max(k.vc_deal_no) vc_deal_no,
		max(k.en_real_ratio) en_real_ratio ,
		max(tp.c_settle_flag) c_settle_flag,
		sum(decode(nvl(thm.EN_MORTAGAGE_BALANCE, 0), 0, 0,(nvl(a.EN_DEAL_BALANCE, 0) + nvl(a.EN_REDEEM_INTEREST, 0)) / nvl(thm.EN_MORTAGAGE_BALANCE, 0) * 100)) EN_APPT_RATIO,
		min(k.l_institution_code) l_institution_code,
		min(k.vc_institution_names) vc_institution_names
	FROM
		THGREGISTER a,
		tpendsettle tp,
		TENTRUSTDIRECTION b,
		TSTOCKINFO c,
		TFUNDINFO d,
		TCOMBI e ,
		tasset h,
		(
		SELECT
			a.l_date,
			a.l_entrust_serial_no,
			a.l_trade_rival_no,
			a.c_first_settle_type,
			a.c_second_settle_type,
			a.vc_deal_no,
			a.en_real_ratio en_real_ratio,
			a.l_fund_id,
			a.l_basecombi_id ,
			a.c_entrust_direction ,
			a.vc_inter_code,
			a.c_busin_class,
			a.l_institution_code,
			(
			SELECT
				CASE
					WHEN nvl(tu.l_institution_code, 0) > 0 THEN (to_char(tu.l_institution_code) || ''-'' || tu.vc_institution_name)
					ELSE ''''
				END
			FROM
				tinstitutioninfo tu
			WHERE
				tu.l_institution_code = a.l_institution_code) vc_institution_names
		FROM
			tbankrealdeal a
		WHERE
			a.l_date = sf_init_date()
	UNION ALL
		SELECT
			a.l_date,
			a.l_entrust_serial_no,
			a.l_trade_rival_no,
			a.c_first_settle_type,
			a.c_second_settle_type,
			a.vc_deal_no,
			a.en_real_ratio en_real_ratio,
			a.l_fund_id,
			a.l_basecombi_id ,
			a.c_entrust_direction ,
			a.vc_inter_code,
			a.c_busin_class,
			a.l_institution_code,
			(
			SELECT
				CASE
					WHEN nvl(tu.l_institution_code, 0) > 0 THEN (to_char(tu.l_institution_code) || ''-'' || tu.vc_institution_name)
					ELSE ''''
				END
			FROM
				tinstitutioninfo tu
			WHERE
				tu.l_institution_code = a.l_institution_code) vc_institution_names
		FROM
			thisbankrealdeal a ) k,
		ttraderival m,
		(
		SELECT
			a.L_RIVAL_ID,
			sf_o3_concat(b.l_group_id) l_group_id,
			sf_o3_concat(c.vc_group_name) vc_group_names
		FROM
			TTRADERIVAL a,
			ttraderivalgroupdetail b,
			TTRADERIVALGROUP c
		WHERE
			a.L_RIVAL_ID = b.L_RIVAL_ID
			AND b.L_GROUP_ID = c.L_GROUP_ID
		GROUP BY
			a.L_RIVAL_ID ) MC,
		ttraderival mm,
		(
		SELECT
			e.l_serial_no,
			e.l_date,
			sum(nvl(e.L_MORTAGAGE_AMOUNT, 0) * nvl(s.en_zzd_full_price, 0)) EN_MORTAGAGE_BALANCE
		FROM
			thgmortagage e,
			tstockinfo s
		WHERE
			e.vc_inter_code = s.vc_inter_code
			AND e.C_EFFECT_STATUS = ''1''
			AND e.c_bail_type IN (''1'', ''2'')
		GROUP BY
			e.l_serial_no,
			e.l_date) thm
	WHERE
		a.c_entrust_direction = b.c_entrust_direction
		AND a.c_market_no = b.c_market_no
		AND a.L_SERIAL_NO = tp.L_SERIAL_NO(+)
		AND a.l_serial_no = thm.l_serial_no(+)
		AND a.l_hg_date = thm.l_date(+)
		AND a.vc_inter_code = c.vc_inter_code
		AND a.l_fund_id = d.l_fund_id
		AND a.l_basecombi_id = e.l_combi_id
		AND a.c_market_no IN (''1'', ''2'', ''5'')
		AND e.l_asset_id = h.l_asset_id
		AND m.L_RIVAL_ID = MC.L_RIVAL_ID(+)
		AND m.l_masterorg_rival_id = mm.L_RIVAL_ID(+)
		AND a.l_hg_date = k.l_date(+)
		AND a.l_entrust_serial_no = k.l_entrust_serial_no(+)
		AND c.c_stock_type NOT IN (''x'', ''A'', ''z'')
		AND a.l_rival_id = m.l_rival_id(+)
		AND e.c_combi_status NOT IN (''2'', ''3'')
		AND a.l_redeem_lawdate >= sf_init_date()
		AND a.l_redeem_liquidate > sf_init_date()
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
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || a.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
		AND (a.c_redeal_flag = ''0''
			OR (a.c_redeal_flag = ''1''
				AND a.L_REDEEM_LIQUIDATE = sf_init_date()))
	GROUP BY
		a.l_hg_date,
		a.l_serial_no,
		a.l_settle_speed,
		a.l_redeem_lawdate,
		a.l_redeem_liquidate,
		a.l_settle_date,
		a.l_redeal_date,
		a.l_fund_id,
		e.vc_combi_no,
		d.vc_fund_name,
		d.vc_fund_managers,
		e.vc_combi_name,
		a.c_entrust_direction,
		a.c_market_no,
		c.vc_report_code,
		b.vc_entrustdir_name,
		a.l_operator_no,
		a.vc_inter_code,
		c.c_stock_type,
		a.c_redeal_flag,
		c.c_asset_class,
		e.l_combi_id,
		h.l_asset_id,
		h.vc_asset_name,
		a.c_trustee
UNION ALL
	SELECT
		/*+ all_rows*/
		''0'' flag,
		a.c_trustee,
		to_char(a.l_hg_date) l_hg_date,
		a.l_serial_no,
		a.l_settle_speed,
		to_char(nvl(a.l_redeem_lawdate, 0)) l_redeem_lawdate,
		to_char(nvl(a.l_redeem_liquidate, 0)) l_redeem_liquidate,
		to_char(nvl(a.l_settle_date, 0)) l_settle_date,
		a.l_fund_id,
		e.vc_combi_no,
		d.vc_fund_name,
		d.vc_fund_managers,
		to_char(nvl(a.l_redeal_date, 0)) l_redeal_date,
		h.l_asset_id,
		h.vc_asset_name,
		min(h.vc_asset_no) vc_asset_no,
		e.vc_combi_name,
		a.c_entrust_direction,
		a.c_market_no,
		c.vc_report_code,
		min(a.L_REDEEM_DAYS) part,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)* a.l_deal_amount) l_deal_amount,
		decode(sum(a.l_deal_amount), 0, 0, sum(a.en_deal_price * a.l_deal_amount)/ sum(a.l_deal_amount)) en_interest_rate,
		sum(decode(b.c_fund_direction, ''1'', 1,-1)* a.en_deal_balance-a.en_fee) en_net_zj,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)*(a.en_deal_balance + a.en_redeem_interest - nvl((SELECT max(cu.en_occur_balance) FROM THISCURRENTS cu WHERE k.l_date = cu.l_date AND k.vc_deal_no = cu.vc_deal_no AND k.l_fund_id = cu.l_fund_id AND k.l_basecombi_id = cu.l_basecombi_id AND k.c_entrust_direction = cu.c_entrust_direction AND k.vc_inter_code = cu.vc_inter_code AND cu.l_busin_flag = 41708), 0) )) en_ret_zj,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)*(a.en_deal_balance + a.en_redeem_interest)) en_settle_zj,
		sum(decode(b.c_fund_direction, ''1'', -1, 1)* a.en_redeem_interest-a.en_fee) en_profit,
		Sum(Decode(b.c_Entrust_Direction, ''5'', -1, 1) * a.En_Now_Interest) En_Now_Interest,
		sum(a.en_redeem_interest-a.en_fee - (a.en_deal_balance + a.en_fee)* nvl(nvl(nvl((SELECT max(decode(l_days, 0, 0,(en_year_rate / l_days))) FROM TINTERESTRATE WHERE vc_currency_no = ''CNY'' AND l_rate_type = ''1'' AND l_fund_id = a.l_fund_id AND L_ASSET_ID = h.l_asset_id),(SELECT max(decode(l_days, 0, 0,(en_year_rate / l_days))) FROM TINTERESTRATE WHERE vc_currency_no = ''CNY'' AND l_rate_type = ''1'' AND l_fund_id = a.l_fund_id)), (SELECT max(decode(l_days, 0, 0,(en_year_rate / l_days))) FROM TINTERESTRATE WHERE vc_currency_no = ''CNY'' AND l_rate_type = ''1'' AND l_fund_id =-1)), 0)* decode(a.l_redeem_days, 3, decode(to_number(to_char(to_date(to_char(a.l_date, 99999999), ''yyyymmdd''), ''d'')), 2, 3, 3, 5, 4, 5, 5, 4, 6, 1, a.l_redeem_days), a.l_redeem_days)) en_extra_profit,
		b.vc_entrustdir_name,
		a.l_operator_no,
		a.vc_inter_code,
		c.c_stock_type,
		a.c_redeal_flag,
		c.c_asset_class,
		e.l_combi_id l_basecombi_id,
		max(m.vc_name) vc_rival_name,
		max(m.vc_all_name) vc_rival_all_name,
		max(a.l_rival_id) l_trade_rival_no,
		max(m.L_UPPER_BANK_ID) L_UPPER_BANK_ID,
		max(m.VC_UPPER_BANK_NAME) VC_UPPER_BANK_NAME,
		max(m.C_ORGMASTERORSLAVE) C_ORGMASTERORSLAVE,
		min(b.c_stock_direction) c_stock_direction,
		sf_get_hgrealcodebyday(min(a.L_REDEEM_DAYS), c.c_stock_type, min(sf_get_tradedate(a.L_HG_DATE, a.l_settle_speed, 2, ''5'', a.l_fund_id)), ''5'') vc_real_code,
		Sum(Decode(b.c_Entrust_Direction, ''5'', -1, 1) * a.En_Now_Interest) En_Total_Interest,
		min(k.c_first_settle_type) c_first_settle_type,
		min(k.c_second_settle_type) c_second_settle_type,
		decode(min(k.c_busin_class), ''O'', ''买断式回购'', ''质押式回购'') vc_hg_type,
		max(MC.vc_group_names) vc_group_names,
		max(mm.vc_name) vc_masterorg_rival_name,
		max(k.vc_deal_no) vc_deal_no,
		max(k.en_real_ratio) en_real_ratio ,
		max(tp.c_settle_flag) c_settle_flag,
		sum(decode(nvl(thm.EN_MORTAGAGE_BALANCE, 0), 0, 0,(nvl(a.EN_DEAL_BALANCE, 0) + nvl(a.EN_REDEEM_INTEREST, 0)) / nvl(thm.EN_MORTAGAGE_BALANCE, 0) * 100)) EN_APPT_RATIO,
		min(k.l_institution_code) l_institution_code,
		min(CASE WHEN nvl(tu.l_institution_code, 0) > 0 THEN (to_char(tu.l_institution_code) || ''-'' || tu.vc_institution_name) ELSE '''' END) vc_institution_names
	FROM
		ThisHGREGISTER a,
		thispendsettle tp,
		TENTRUSTDIRECTION b,
		TSTOCKINFO c,
		TFUNDINFO d,
		TCOMBI e ,
		tasset h,
		thisbankrealdeal k,
		ttraderival m,
		tinstitutioninfo tu,
		(
		SELECT
			a.L_RIVAL_ID,
			sf_o3_concat(b.l_group_id) l_group_id,
			sf_o3_concat(c.vc_group_name) vc_group_names
		FROM
			TTRADERIVAL a,
			ttraderivalgroupdetail b,
			TTRADERIVALGROUP c
		WHERE
			a.L_RIVAL_ID = b.L_RIVAL_ID
			AND b.L_GROUP_ID = c.L_GROUP_ID
		GROUP BY
			a.L_RIVAL_ID ) MC,
		ttraderival mm,
		(
		SELECT
			e.l_serial_no,
			e.l_date,
			sum(nvl(e.L_MORTAGAGE_AMOUNT, 0) * nvl(s.en_zzd_full_price, 0)) EN_MORTAGAGE_BALANCE
		FROM
			thishgmortagage e,
			thisstockinfo s
		WHERE
			e.vc_inter_code = s.vc_inter_code
			AND e.l_date = s.l_date
			AND e.C_EFFECT_STATUS = ''1''
			AND e.c_bail_type IN (''1'', ''2'')
		GROUP BY
			e.l_serial_no,
			e.l_date) thm
	WHERE
		a.c_entrust_direction = b.c_entrust_direction
		AND a.c_market_no = b.c_market_no
		AND a.L_SERIAL_NO = tp.L_SERIAL_NO(+)
		AND a.l_hg_date = tp.L_TRADE_DATE(+)
		AND a.vc_inter_code = c.vc_inter_code
		AND a.l_fund_id = d.l_fund_id
		AND a.l_basecombi_id = e.l_combi_id
		AND a.c_market_no = ''5''
		AND e.l_asset_id = h.l_asset_id
		AND a.l_serial_no = thm.l_serial_no(+)
		AND a.l_hg_date = thm.l_date(+)
		AND a.l_hg_date = k.l_date(+)
		AND a.l_entrust_serial_no = k.l_entrust_serial_no(+)
		AND k.l_institution_code = tu.l_institution_code(+)
		AND c.c_stock_type NOT IN (''x'', ''A'', ''z'')
		AND a.l_rival_id = m.l_rival_id(+)
		AND m.L_RIVAL_ID = MC.L_RIVAL_ID(+)
		AND m.l_masterorg_rival_id = mm.L_RIVAL_ID(+)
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
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || a.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
		AND a.c_redeal_flag <> ''1''
	GROUP BY
		a.l_hg_date,
		a.l_serial_no,
		a.l_settle_speed,
		a.l_redeem_lawdate,
		a.l_redeem_liquidate,
		a.l_settle_date,
		a.l_redeal_date,
		a.l_fund_id,
		e.vc_combi_no,
		d.vc_fund_name,
		d.vc_fund_managers,
		e.vc_combi_name,
		a.c_entrust_direction,
		a.c_market_no,
		c.vc_report_code,
		b.vc_entrustdir_name,
		a.l_operator_no,
		a.vc_inter_code,
		c.c_stock_type,
		a.c_redeal_flag,
		c.c_asset_class,
		e.l_combi_id,
		h.l_asset_id,
		h.vc_asset_name,
		a.c_trustee
UNION ALL
	SELECT
		/*+ all_rows*/
		''1'' flag,
		a.c_trustee,
		To_Char(a.l_Date) l_Hg_Date,
		a.l_Daily_Instruction_No,
		k.l_Settle_Speed,
		To_Char(Nvl(a.l_Redeem_Liquidate, 0)) l_Redeem_Lawdate,
		To_Char(Nvl(a.l_Redeem_Liquidate, 0)) l_Redeem_Liquidate,
		To_Char(Nvl(a.l_End_Date, 0)) l_Settle_Date,
		a.l_Fund_Id,
		e.Vc_Combi_No,
		d.Vc_Fund_Name,
		d.vc_fund_managers,
		decode(a.c_Redeal_Flag, ''1'', To_Char(Nvl(a.l_End_Date, 0)), ''0'') l_Redeal_Date,
		h.l_Asset_Id,
		h.Vc_Asset_Name,
		h.Vc_Asset_No,
		e.Vc_Combi_Name,
		a.c_entrust_direction,
		a.c_market_no,
		c.Vc_Report_Code,
		(a.l_Hg_Days) part,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * k.En_Balance / 100 l_Deal_Amount,
		a.En_Hg_Ratio * 100 En_Interest_Rate,
		Decode(a.c_Entrust_Direction, ''1'', 1, -1) * a.En_Hg_Balance - k.En_Fee En_Net_Jz,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * decode(a.c_Redeal_Flag, ''1'', a.en_redeem_balance, a.en_instr_redeem_balance) En_Ret_Zj,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * decode(a.c_Redeal_Flag, ''1'', a.en_redeem_balance, a.en_instr_redeem_balance) en_settle_zj,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * decode(a.c_Redeal_Flag, ''1'', Nvl(a.en_redeem_balance-a.en_hg_balance, 0), Nvl(en_instr_redeem_balance-a.en_hg_balance, 0)) - k.En_Fee En_Profit,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * a.En_Interest En_Now_Interest,
		0 En_Extra_Profit,
		f.Vc_Item_Name Vc_Entrustbir_Name,
		a.l_Operator_No l_Operator_No,
		c.Vc_Inter_Code,
		c.c_Stock_Type,
		a.c_Redeal_Flag,
		c.c_Asset_Class,
		a.l_Basecombi_Id l_Basecombi_Id,
		m.Vc_Name Vc_Rival_Name,
		m.Vc_All_Name Vc_Rival_All_Name,
		a.l_Trade_Rival_No,
		m.L_UPPER_BANK_ID,
		m.VC_UPPER_BANK_NAME,
		m.C_ORGMASTERORSLAVE C_ORGMASTERORSLAVE,
		Decode(a.c_Entrust_Direction, ''1'', ''2'', ''1'') c_Stock_Direction,
		c.vc_report_code vc_real_code,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) *(a.En_Hg_Balance * a.En_Hg_Ratio / 365 * a.l_Hg_Days) En_Total_Interest,
		k.c_first_settle_type c_first_settle_type,
		k.c_second_settle_type c_second_settle_type,
		''买断式回购'' vc_hg_type,
		MC.vc_group_names,
		mm.vc_name vc_masterorg_rival_name,
		k.vc_deal_no,
		k.en_real_ratio en_real_ratio ,
		tp.c_settle_flag,
		0 EN_APPT_RATIO,
		0 l_institution_code,
		'''' vc_institution_names
	FROM
		Ttreatyhgdetail a,
		tpendsettle tp,
		(
		SELECT
			l_Direct_Date,
			l_Daily_Instruction_No,
			l_Index_Daily_Modify
		FROM
			tinstruction
		WHERE
			c_Instruction_Status = ''1''
			AND c_Busin_Class = ''f'' ) ti,
		Tstockinfo c,
		Tfundinfo d,
		Tcombi e,
		Tasset h,
		Tbankrealdeal_Tmp k,
		Ttraderival m,
		Tdictionary f ,
		(
		SELECT
			a.L_RIVAL_ID,
			sf_o3_concat(b.l_group_id) l_group_id,
			sf_o3_concat(c.vc_group_name) vc_group_names
		FROM
			TTRADERIVAL a,
			ttraderivalgroupdetail b,
			TTRADERIVALGROUP c
		WHERE
			a.L_RIVAL_ID = b.L_RIVAL_ID
			AND b.L_GROUP_ID = c.L_GROUP_ID
		GROUP BY
			a.L_RIVAL_ID) MC,
		ttraderival mm
	WHERE
		a.Vc_Inter_Code = c.Vc_Inter_Code
		AND a.l_date = ti.l_Direct_Date
		AND a.l_Daily_Instruction_No = ti.l_Daily_Instruction_No
		AND a.l_Index_Daily_Modify = ti.l_Index_Daily_Modify
		AND to_char(k.l_serial_no) = tp.vc_original_no(+)
		AND k.l_date = tp.l_trade_date(+)
		AND a.l_Fund_Id = d.l_Fund_Id
		AND a.l_Basecombi_Id = e.l_Combi_Id
		AND e.l_Asset_Id = h.l_Asset_Id
		AND a.l_Date = k.l_Date
		AND a.l_Daily_Instruction_No = k.l_Daily_Instruction_No
		AND c.c_stock_type NOT IN (''x'', ''A'', ''z'')
		AND a.c_Entrust_Direction = k.c_Entrust_Direction
		AND a.l_Trade_Rival_No = m.l_Rival_Id(+)
		AND m.L_RIVAL_ID = MC.L_RIVAL_ID(+)
		AND m.l_masterorg_rival_id = mm.L_RIVAL_ID(+)
		AND a.c_Entrust_Direction = f.c_Lemma_Item
		AND f.l_Dictionary_No = 60086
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
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || c.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
		AND (a.c_redeal_flag = ''0''
			OR (a.c_redeal_flag = ''1''
				AND a.L_REDEEM_LIQUIDATE = 20261022))
UNION ALL
	SELECT
		/*+ all_rows*/
		''1'' flag,
		a.c_trustee ,
		To_Char(a.l_Date) l_Hg_Date,
		a.l_Daily_Instruction_No,
		k.l_Settle_Speed,
		To_Char(Nvl(a.l_Redeem_Liquidate, 0)) l_Redeem_Lawdate,
		To_Char(Nvl(a.l_Redeem_Liquidate, 0)) l_Redeem_Liquidate,
		To_Char(Nvl(a.l_End_Date, 0)) l_Settle_Date,
		a.l_Fund_Id,
		e.Vc_Combi_No,
		d.Vc_Fund_Name,
		d.vc_fund_managers,
		decode(a.c_Redeal_Flag, ''1'', To_Char(Nvl(a.l_End_Date, 0)), ''0'') l_Redeal_Date,
		h.l_Asset_Id,
		h.Vc_Asset_Name,
		h.Vc_Asset_No,
		e.Vc_Combi_Name,
		a.c_entrust_direction,
		a.c_market_no,
		c.Vc_Report_Code,
		(a.l_Hg_Days) part,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * k.En_Balance / 100 l_Deal_Amount,
		a.En_Hg_Ratio * 100 En_Interest_Rate,
		Decode(a.c_Entrust_Direction, ''1'', 1, -1) * a.En_Hg_Balance - k.En_Fee En_Net_Jz,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * decode(a.c_Redeal_Flag, ''1'', a.en_redeem_balance, a.en_instr_redeem_balance) En_Ret_Zj,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * decode(a.c_Redeal_Flag, ''1'', a.en_redeem_balance, a.en_instr_redeem_balance) en_settle_zj,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * decode(a.c_Redeal_Flag, ''1'', Nvl(a.en_redeem_balance-a.en_hg_balance, 0), Nvl(en_instr_redeem_balance-a.en_hg_balance, 0)) - k.En_Fee En_Profit,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) * a.En_Interest En_Now_Interest,
		0 En_Extra_Profit,
		f.Vc_Item_Name Vc_Entrustbir_Name,
		a.l_Operator_No l_Operator_No,
		c.Vc_Inter_Code,
		c.c_Stock_Type,
		a.c_Redeal_Flag,
		c.c_Asset_Class,
		a.l_Basecombi_Id l_Basecombi_Id,
		m.Vc_Name Vc_Rival_Name,
		m.Vc_All_Name Vc_Rival_All_Name,
		m.L_RIVAL_ID l_trade_rival_no,
		m.L_UPPER_BANK_ID,
		m.VC_UPPER_BANK_NAME,
		m.C_ORGMASTERORSLAVE C_ORGMASTERORSLAVE,
		Decode(a.c_Entrust_Direction, ''1'', ''2'', ''1'') c_Stock_Direction,
		c.vc_report_code vc_real_code,
		Decode(a.c_Entrust_Direction, ''1'', -1, 1) *(a.En_Hg_Balance * a.En_Hg_Ratio / 365 * a.l_Hg_Days) En_Total_Interest,
		k.c_first_settle_type c_first_settle_type,
		k.c_second_settle_type c_second_settle_type,
		''买断式回购'' vc_hg_type,
		MC.vc_group_names,
		mm.vc_name vc_masterorg_rival_name,
		k.vc_deal_no,
		k.en_real_ratio en_real_ratio ,
		tp.c_settle_flag,
		0 EN_APPT_RATIO,
		0 l_institution_code,
		'''' vc_institution_names
	FROM
		(
		SELECT
			*
		FROM
			Ttreatyhgdetail
	UNION
		SELECT
			*
		FROM
			Thistreatyhgdetail) a,
		thispendsettle tp,
		(
		SELECT
			l_Direct_Date,
			l_Daily_Instruction_No,
			l_Index_Daily_Modify
		FROM
			thisinstruction
		WHERE
			c_Instruction_Status = ''1''
			AND c_Busin_Class = ''f''
			AND c_Deal_Execute_Status IN (''3'')) ti, Thisstockinfo c, Tfundinfo d, Tcombi e, Tasset h, Tbankrealdeal_Tmp k, Ttraderival m, Tdictionary f , (
		SELECT
			a.L_RIVAL_ID,
			sf_o3_concat(b.l_group_id) l_group_id,
			sf_o3_concat(c.vc_group_name) vc_group_names
		FROM
			TTRADERIVAL a,
			ttraderivalgroupdetail b,
			TTRADERIVALGROUP c
		WHERE
			a.L_RIVAL_ID = b.L_RIVAL_ID
			AND b.L_GROUP_ID = c.L_GROUP_ID
		GROUP BY
			a.L_RIVAL_ID) MC,
		ttraderival mm
	WHERE
		a.l_date = c.l_date
		AND a.Vc_Inter_Code = c.Vc_Inter_Code
		AND a.l_date = ti.l_Direct_Date
		AND a.l_Daily_Instruction_No = ti.l_Daily_Instruction_No
		AND a.l_Index_Daily_Modify = ti.l_Index_Daily_Modify
		AND to_char(k.l_serial_no) = tp.vc_original_no(+)
		AND k.l_date = tp.l_trade_date(+)
		AND a.l_Fund_Id = d.l_Fund_Id
		AND a.l_Basecombi_Id = e.l_Combi_Id
		AND e.l_Asset_Id = h.l_Asset_Id
		AND a.l_Date = k.l_Date
		AND a.l_Daily_Instruction_No = k.l_Daily_Instruction_No
		AND c.c_stock_type NOT IN (''x'', ''A'', ''z'')
		AND a.c_Entrust_Direction = k.c_Entrust_Direction
		AND a.l_Trade_Rival_No = m.l_Rival_Id(+)
		AND m.L_RIVAL_ID = MC.L_RIVAL_ID(+)
		AND m.l_masterorg_rival_id = mm.L_RIVAL_ID(+)
		AND a.c_Entrust_Direction = f.c_Lemma_Item
		AND f.l_Dictionary_No = 60086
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
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || c.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
		AND a.c_redeal_flag <> ''1'') x
WHERE
	1 = 1
	AND rownum <= 150000
	  '),
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-contract');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-contract', 1, '成交日期', 'Y', 'matchdate', NULL, 'L_DATE');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-contract', 2, '产品编号', 'Y', 'product_id', NULL, 'L_FUND_ID');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-contract');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 1, '回购到期清算金额', 'N', 'BB_DUE_CLEARAMT', 'EN_SETTLE_ZJ', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 2, '买卖方向', 'N', 'BSFLAG', 'C_ENTRUST_DIRECTION', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 3, '清算速度', 'N', 'CLEAR_SPD', 'l_settle_speed', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 4, '组合编号', 'N', 'COMB_ID', 'L_BASECOMBI_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 5, '回购金额', 'N', 'CONTRACT_BB_AMT', 'EN_NET_ZJ', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 6, '到期日期', 'N', 'DUE_TRD_DATE', 'L_REDEEM_LIQUIDATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 7, '成交序号', 'Y', 'MATCHSNO', 'L_SERIAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 8, '价格', 'N', 'MATCH_PRICE', 'EN_INTEREST_RATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 9, '资产单元编号', 'N', 'PROJECT_ID', 'L_ASSET_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 10, '交易对手', 'N', 'RIVAL_ID', 'L_TRADE_RIVAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-contract', 11, '证券代码', 'N', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
