-- ============================================================
-- MySQL 版本（由 Oracle 版本自动转换）
-- 原文件: cmp_1_compare_scene_config_A8-O32-realdeal.sql
-- 转换内容:
--   1. TO_CLOB(q'[...]') -> MySQL 字符串 / CONCAT()
--   2. 元数据表(ICC_COMPARE_*)添加前缀: 
--   3. A8业务表(OMS_/OMC_开头)添加前缀: 
--   4. O32业务表保持不变（Oracle库执行）
-- 编码: UTF-8
-- ============================================================

-- ICC 数据迁移核对工具：O32/A8 场景配置脚本
-- 说明：本脚本初始化 成交数据查询 场景配置。

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-realdeal');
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
      'A8-O32-realdeal',
      '场内成交流水',
      'A8',
      'BEX',
      'A8',
      '/api/queryMatchDetailInfo',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      'SELECT
	*
FROM
	(
	SELECT
		/*+ #HINT#228# */
		et.l_batch_serial_no,
		nvl(et.vc_third_reff, ''0'') VC_THIRD_REFF_CLH,
		d.vc_stock_name,
		z.vc_issuer_name,
		nvl(et.vc_third_reff, ''0'') vc_third_reff,
		a.c_busin_class,
		a.l_entrust_serial_no,
		a.vc_deal_no,
		to_char(a.l_date) l_date,
		a.l_fund_id,
		a.l_basecombi_id,
		b.l_asset_id,
		b.vc_combi_no,
		b.vc_combi_name,
		(
		SELECT
			max(m.vc_name)
		FROM
			ttraderival m
		WHERE
			(CASE
				WHEN a.c_entrust_direction IN (''15'', ''16'', ''17'', ''18'') THEN nvl(a.l_trade_rival_no, 0)
				ELSE decode(nvl(et.L_RIVAL_ID, 0), 0, a.l_trade_rival_no, et.L_RIVAL_ID)
			END) = m.l_rival_id) vc_rival_name,
		nvl(et.L_SETTLE_SPEED, ti.L_SETTLE_SPEED)L_SETTLE_SPEED,
		ti.L_ADVISE_ID,
		(CASE
			WHEN d.C_MARKET_NO= ''1'' THEN ''001''
			WHEN d.C_MARKET_NO= ''2'' THEN ''002''
			WHEN d.C_MARKET_NO= ''3'' THEN ''011''
			WHEN d.C_MARKET_NO= ''4'' THEN ''009''
			WHEN d.C_MARKET_NO= ''5'' THEN ''003''
			WHEN d.C_MARKET_NO= ''6'' THEN ''004''
			WHEN d.C_MARKET_NO= ''7'' THEN ''007''
			WHEN d.C_MARKET_NO= ''9'' THEN ''010''
			WHEN d.C_MARKET_NO= ''j'' THEN ''006''
			WHEN d.C_MARKET_NO= ''k'' THEN ''012''
			WHEN d.C_MARKET_NO= ''n'' THEN ''015''
			WHEN d.C_MARKET_NO= ''o'' THEN ''016''
			WHEN d.C_MARKET_NO= ''r'' THEN ''018''
			ELSE ''001''
		END) C_MARKET_NO,
		(CASE
			WHEN d.c_asset_class = ''3'' THEN a.en_deal_price - decode(h.C_NET_PRICE, 1, 0, nvl(h.en_real_interest, 0))
			WHEN (a.c_busin_class = ''6'')
				AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN decode(a.l_deal_amount, 0, 0, tr.en_total_deal_balance / a.l_deal_amount)
				ELSE a.en_deal_price
			END) EN_PRICE_JJ,
		(CASE
			WHEN d.c_asset_class = ''3'' THEN a.en_deal_price + decode(h.C_NET_PRICE, 0, 0, nvl(h.en_real_interest, 0))
			WHEN (a.c_busin_class = ''6'')
				AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN decode(a.l_deal_amount, 0, 0, tr.en_total_deal_balance / a.l_deal_amount)
				ELSE a.en_deal_price
			END) EN_PRICE_QJ,
		a.L_BUSINESS_TIME,
		CASE
			WHEN a.c_entrust_direction = ''O''
			OR a.c_entrust_direction IN (''11'', ''12'', ''13'') THEN ''00''

			WHEN a.c_entrust_direction IN (''P'', ''p'')
			OR (a.c_entrust_direction = ''C'' AND a.c_market_no = ''6'') THEN ''03''

			WHEN a.c_entrust_direction IN (''Q'', ''q'') THEN ''04''

			WHEN a.c_entrust_direction = ''D''
			OR (a.c_entrust_direction = ''r'' AND a.c_market_no IN (''1'', ''2'')) THEN ''05''

			WHEN a.c_entrust_direction = ''z'' THEN ''06''
			WHEN a.c_entrust_direction = ''33'' THEN ''07''
			WHEN a.c_entrust_direction = ''34'' THEN ''08''
			WHEN a.c_entrust_direction = ''1'' THEN ''0B''
			WHEN a.c_entrust_direction = ''2'' THEN ''0S''
			WHEN a.c_entrust_direction = ''C'' AND a.c_market_no = ''5'' THEN ''2B''
			WHEN a.c_entrust_direction = ''C'' THEN ''0D''
			WHEN a.c_entrust_direction = ''b'' THEN ''0E''
			WHEN a.c_entrust_direction = ''A'' THEN ''0G''
			WHEN a.c_entrust_direction = ''B'' THEN ''0H''
			WHEN a.c_entrust_direction = ''9'' THEN ''0J''
			WHEN a.c_entrust_direction = ''E'' THEN ''0k''
			WHEN a.c_entrust_direction IN (''T'') THEN ''0n''
			WHEN a.c_entrust_direction IN (''U'') THEN ''0p''
			WHEN a.c_entrust_direction = ''5'' THEN ''0R''
			WHEN a.c_entrust_direction = ''6'' THEN ''0Q''
			WHEN a.c_entrust_direction = ''e'' THEN ''0u''
			WHEN a.c_entrust_direction = ''f'' THEN ''0v''
			WHEN a.c_entrust_direction = ''0'' THEN ''0Y''
			WHEN a.c_entrust_direction = ''G'' THEN ''0Z''
			WHEN a.c_entrust_direction = ''g'' THEN ''0z''
			WHEN a.c_entrust_direction = ''15'' THEN ''0b''
			WHEN a.c_entrust_direction = ''16'' THEN ''0c''
			WHEN a.c_entrust_direction = ''V'' AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1U''
			WHEN a.c_entrust_direction = ''Y'' AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1V''
			WHEN a.c_entrust_direction = ''X'' AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1W''
			WHEN a.c_entrust_direction = ''W'' AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1X''
			WHEN a.c_entrust_direction = ''1k'' THEN ''1a''
			WHEN a.c_entrust_direction = ''K'' THEN ''2C''
			WHEN a.c_entrust_direction = ''F'' THEN ''2D''
			WHEN a.c_entrust_direction = ''i'' THEN ''2G''
			WHEN a.c_entrust_direction = ''1e'' THEN ''2Y''
			WHEN a.c_entrust_direction = ''20'' THEN ''2y''
			WHEN a.c_entrust_direction = ''3'' THEN ''3B''
			WHEN a.c_entrust_direction IN (''18'', ''8'', ''38'', ''40'', ''43'') THEN ''3Q''
			WHEN a.c_entrust_direction IN (''17'', ''7'', ''37'', ''39'', ''42'') THEN ''3R''
			WHEN a.c_entrust_direction = ''4'' THEN ''3S''
			WHEN a.c_entrust_direction = ''26'' THEN ''3d''
			WHEN a.c_entrust_direction = ''27'' THEN ''3e''
			WHEN a.c_entrust_direction = ''{'' THEN ''4B''
			WHEN a.c_entrust_direction = ''*'' THEN ''4M''
			WHEN a.c_entrust_direction = ''+'' THEN ''4N''
			WHEN a.c_entrust_direction = ''['' THEN ''4S''
			WHEN a.c_entrust_direction = '']'' THEN ''5B''
			WHEN a.c_entrust_direction = ''}'' THEN ''5S''
			WHEN a.c_entrust_direction = ''`'' THEN ''6B''
			WHEN a.c_entrust_direction = ''V'' AND a.c_market_no IN (''1'', ''2'') THEN ''7A''
			WHEN a.c_entrust_direction = ''Y'' AND a.c_market_no IN (''1'', ''2'') THEN ''7B''
			WHEN a.c_entrust_direction = ''X'' AND a.c_market_no IN (''1'', ''2'') THEN ''7C''
			WHEN a.c_entrust_direction = ''W'' AND a.c_market_no IN (''1'', ''2'') THEN ''7D''
			WHEN a.c_entrust_direction = ''R'' THEN ''7G''
			WHEN a.c_entrust_direction = ''67'' THEN ''7H''
			WHEN a.c_entrust_direction = ''68'' THEN ''7I''
			WHEN a.c_entrust_direction = ''S'' THEN ''7J''
			WHEN a.c_entrust_direction = ''71'' THEN ''7K''
			WHEN a.c_entrust_direction = ''23'' THEN ''7S''
			WHEN a.c_entrust_direction = ''N'' THEN ''7e''
			WHEN a.c_entrust_direction = ''m'' THEN ''85''
			WHEN a.c_entrust_direction = ''n'' THEN ''86''
			WHEN a.c_entrust_direction = ''2t'' THEN ''FU''
			WHEN a.c_entrust_direction = ''2s'' THEN ''FV''
			WHEN a.c_entrust_direction = ''?'' THEN ''QM''
			WHEN a.c_entrust_direction = ''-'' THEN ''QN''
			ELSE ''-''
		END c_entrust_direction,
		c.vc_report_direction,
		c.vc_entrustdir_name,
		a.l_deal_amount,
		(CASE
			WHEN (a.c_busin_class = ''6'')
				AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN decode(a.l_deal_amount, 0, 0, tr.en_total_deal_balance / a.l_deal_amount)
				ELSE a.en_deal_price
			END) en_deal_price,
		round(((CASE WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN a.l_deal_amount * 100 WHEN (d.c_stock_type IN (''22'', ''-'', ''+'')) OR (a.c_entrust_direction IN (''26'', ''27'', ''58'', ''60'', ''64'', ''65'', ''66'', ''`'')) OR (a.l_deal_amount = 0) THEN a.EN_BALANCE WHEN (a.c_busin_class = ''6'') AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN tr.en_total_deal_balance ELSE a.l_deal_amount * a.en_deal_price END )* decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1))), 2) en_deal_balance,
		a.l_Realdeal_Serial_No,
		a.vc_report_code,
		a.vc_stockholder_id,
		a.vc_report_seat,
		nvl(et.VC_RIVAL_SEAT, ''N/A'') VC_RIVAL_SEAT,
		(
		SELECT
			max(op.vc_operator_name)
		FROM
			toperator op
		WHERE
			decode(nvl(et.l_operator_no, 0), 0, a.l_operator_no, et.l_operator_no)= op.l_operator_no) vc_operator_name,
		a.EN_FUT_CLOSE_PROFIT,
		ti.VC_SUMMARY,
		(
		SELECT
			a.vc_currency_name
		FROM
			tcurrencyinfo a
		WHERE
			a.vc_currency_no = d.VC_TRADE_CURRENCY_NO) vc_currency_name,
		nvl(et.c_invest_type, (SELECT max(ins.c_invest_type) FROM tinstructionstock ins WHERE a.l_daily_instruction_no = ins.l_daily_instruction_no AND a.l_index_daily_modify = ins.l_index_daily_modify)) AS c_invest_type,
		case 
			when et.c_invest_type = ''a'' then ''0''
			when et.c_invest_type = ''b'' then ''1''
			when et.c_invest_type = ''c'' then ''2''
		 	else ''0''
		end AS TRD_POSITION_TYPE,
		e.vc_fund_name,
		e.VC_FUND_CODE,
		e.vc_currency_no vc_currency_no_bb,
		a.EN_FEE_YJ,
		a.EN_FEE_ZG,
		a.EN_FEE_JS,
		a.EN_FEE_YH,
		a.EN_FEE_GH,
		a.EN_FEE_JY,
		a.EN_FEE_JS2,
		a.EN_FEE_JG,
		a.EN_FEE_QT,
		a.EN_FEE_GH_TOTAL,
		round((CASE WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN a.l_deal_amount * 100 WHEN (d.c_stock_type IN (''22'', ''-'', ''+'')) OR (a.c_entrust_direction IN (''26'', ''27'', ''58'', ''60'', ''64'', ''65'', ''66'', ''`'')) OR a.l_deal_amount = 0 THEN a.EN_BALANCE WHEN (a.c_busin_class = ''6'') AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN tr.en_total_deal_balance ELSE a.l_deal_amount * a.en_deal_price END ) * decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1)) * CASE WHEN d.c_market_no IN (''n'', ''o'') AND wx.c_entrust_direction = ''1'' THEN cc.en_ask_price / decode(cc.l_unit_amount, 0, 1, cc.l_unit_amount) WHEN d.c_market_no IN (''n'', ''o'') AND wx.c_entrust_direction = ''2'' THEN cc.en_bid_price / decode(cc.l_unit_amount, 0, 1, cc.l_unit_amount) ELSE cc.en_mid_price / decode(cc.l_unit_amount, 0, 1, cc.l_unit_amount) END , 2) en_deal_balance_bb,
		decode(nvl(v.en_fund_value, 0), 0, 0, (CASE WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN a.l_deal_amount * 100 WHEN (d.c_stock_type IN (''22'', ''-'', ''+'')) OR (a.c_entrust_direction IN (''26'', ''27'', ''58'', ''60'', ''64'', ''65'', ''66'', ''`'')) OR a.l_deal_amount = 0 THEN a.EN_BALANCE WHEN (a.c_busin_class = ''6'') AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN tr.en_total_deal_balance ELSE a.l_deal_amount * a.en_deal_price END ) * decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1)) * sf_currency_rate(a.l_date, d.vc_trade_currency_no, e.vc_currency_no, e.l_fund_id, e.l_set_no) / v.en_fund_value * 100) en_deal_ratio,
		CASE
			WHEN (c.c_entrust_direction = ''X'')
			OR (c.c_entrust_direction = ''58''
				AND a.l_deal_amount = 0) THEN 1
			WHEN c.c_entrust_direction = ''Y'' THEN -1
			ELSE decode(c.c_fund_direction, ''1'', 1, ''2'', -1, 0)
		END * (CASE
			WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN a.l_Deal_Amount * 100
			WHEN (d.c_stock_type IN (''22'', ''-'', ''+''))
				OR (a.c_entrust_direction IN (''26'', ''27'', ''58'', ''60'', ''64'', ''65'', ''66'', ''`''))
					OR a.l_Deal_Amount = 0 THEN a.EN_BALANCE - a.l_Deal_Amount * decode(h.c_net_price, ''0'', Nvl(h.en_real_interest, 0), 0)
					WHEN (a.c_busin_class = ''6'')
						AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN tr.en_total_deal_balance
						ELSE a.l_Deal_Amount * (a.en_deal_price - decode(h.c_net_price, ''0'', Nvl(h.en_real_interest, 0), 0))
					END) * decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1)) en_net_balance,
		CASE
			WHEN nvl(g.L_SECURITIES_BRANCH_QH, 0)<> 0
			AND a.c_market_no IN (''3'', ''4'', ''7'', ''9'', ''i'', ''k'') THEN vb2.VC_BROKER_NO
			WHEN g.L_SECURITIES_BRANCH IS NOT NULL THEN vb1.VC_BROKER_NO
		END VC_BROKER_NO,
		CASE
			WHEN nvl(g.L_SECURITIES_BRANCH_QH, 0)<> 0
			AND a.c_market_no IN (''3'', ''4'', ''7'', ''9'', ''i'', ''k'') THEN vb2.vc_broker_name
			WHEN g.L_SECURITIES_BRANCH IS NOT NULL THEN vb1.vc_broker_name
		END vc_broker_name ,
		tlab.VC_LABEL_FULL_NAME,
		taffs.l_affiliation_modify_date,
		taffs.l_affiliation_modify_time,
		taffs.l_affiliation_modify_status,
		nvl(e.vc_fund_managers, '''') vc_fund_managers,
		nvl(a.c_deal_origin, ''0'') c_deal_origin,
		nvl(a.c_insider_trading, ''0'') c_insider_trading,
		'''' C_INVEST_TYPE_NEW,
		'' '' vc_grouptype_name,
		'' '' vc_group_name,
		d.vc_international_code,
		d.vc_ric_code,
		d.vc_sedol_code,
		d.vc_cusip_code,
		d.vc_bloomberg_code,
		a.l_report_serial_no,
		round(CASE WHEN (c.c_entrust_direction = ''X'') OR (c.c_entrust_direction = ''58'' AND a.l_deal_amount = 0) THEN 1 WHEN c.c_entrust_direction = ''Y'' THEN -1 ELSE decode(c.c_fund_direction, ''1'', 1, ''2'', -1, 0) END * (CASE WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN a.l_Deal_Amount * (100 + decode(h.c_net_price, 0, 0, Nvl(h.en_real_interest, 0))) WHEN (d.c_stock_type IN (''22'', ''-'', ''+'')) OR (a.c_entrust_direction IN (''26'', ''27'', ''58'', ''60'', ''64'', ''65'', ''66'', ''`'')) OR a.l_Deal_Amount = 0 THEN a.EN_BALANCE + a.l_Deal_Amount * decode(h.c_net_price, 0, 0, Nvl(h.en_real_interest, 0)) WHEN (a.c_busin_class = ''6'') AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN tr.en_total_deal_balance ELSE a.l_Deal_Amount * (a.en_deal_price + decode(h.c_net_price, 0, 0, Nvl(h.en_real_interest, 0))) END) * decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1)), 2) en_full_balance,
		(CASE
			WHEN c.c_entrust_direction = ''X'' THEN 1
			WHEN c.c_entrust_direction = ''Y'' THEN -1
			ELSE decode(c.c_fund_direction, ''1'', 1, ''2'', -1, 0)
		END * ((CASE
			WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN a.l_Deal_Amount * (100 + decode(h.c_net_price, 0, 0, Nvl(h.en_real_interest, 0)))
			WHEN (d.c_stock_type IN (''22'', ''-'', ''+''))
				OR (a.c_entrust_direction IN (''26'', ''27'', ''58'', ''60'', ''64'', ''65'', ''66'', ''`''))
					OR a.l_deal_amount = 0 THEN a.EN_BALANCE + a.l_Deal_Amount * decode(h.c_net_price, 0, 0, Nvl(h.en_real_interest, 0))
					WHEN (a.c_busin_class = ''6'')
						AND (a.c_entrust_direction IN (''P'', ''Q'')) THEN tr.en_total_deal_balance
						ELSE a.l_Deal_Amount * (a.en_deal_price + decode(h.c_net_price, 0, 0, Nvl(h.en_real_interest, 0)))
					END) * decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1)) + (CASE
			WHEN c.c_entrust_direction = ''X'' THEN -1
			WHEN c.c_entrust_direction = ''Y'' THEN 1
			ELSE decode(c.c_fund_direction, ''1'',-1, ''2'', 1, 0)
		END )* (nvl(a.EN_FEE_JY, 0) + nvl(a.EN_FEE_YH, 0) + nvl(a.EN_FEE_GH, 0) + nvl(a.EN_FEE_YJ, 0) + nvl(a.EN_FEE_JS, 0) + nvl(a.EN_FEE_ZG, 0) + nvl(a.EN_FEE_QT, 0) + nvl(a.EN_FEE_JS2, 0) + nvl(a.EN_FEE_JG, 0) ))) en_full_balance_fee,
		ti.l_direct_operator l_direct_operator,
		ti.l_direct_instead_operator,
		decode(nvl(a.c_margined_out, ''''), ''0'', ''否'', ''1'', ''是'', '''') c_margined_out,
		wx.vc_price_name,
		d.vc_mixed_type,
		a.C_VALID,
		CASE
			WHEN et.l_entrust_time = 0
			OR a.l_business_time = 0 THEN 0
			ELSE (to_date(to_char(a.l_business_time, ''000000''), ''hh24:mi:ss'')- to_date(to_char(et.l_entrust_time, ''000000''), ''hh24:mi:ss''))* 24 * 60
		END AS l_deal_minutes,
		nvl(decode(d.c_asset_class, ''3'', round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, d.en_last_price, 0, ''1'', ''1''), 6), 0), 0) EN_BOND_YIELD,
		CASE
			WHEN d.c_asset_class = ''3''
			AND a.c_entrust_direction IN(''3'', ''4'') THEN nvl(round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, a.en_deal_price), 6), 0)
			ELSE 0
		END EN_BOND_YIELD_DPRICE,
		sty.vc_stocktype_name,
		tfk.VC_KIND_NAME,
		nvl(et.L_INSTANCE_ID, 0) L_INSTANCE_ID ,
		d.c_asset_class,
		h.C_NET_PRICE,
		d.EN_ZZD_PRICE,
		d.EN_ZZ_PRICE,
		CASE
			WHEN d.c_asset_class = ''3'' THEN round(decode(d.EN_ZZD_PRICE, 0, 0, (a.en_deal_price-d.EN_ZZD_PRICE)/ d.EN_ZZD_PRICE) * 100, 4)
			ELSE 0
		END en_jgpl,
		d.c_stock_property,
		a.C_SELF_MARKET,
		a.C_RIVAL_MARKET,
		a.C_IS_INTERCONNECTION ,
		CASE
			WHEN d.c_asset_class = ''3'' THEN round(decode(d.EN_ZZ_PRICE, 0, 0, (a.en_deal_price-d.EN_ZZ_PRICE)/ d.EN_ZZ_PRICE) * 100, 4)
			ELSE 0
		END en_zzjgpl,
		a.VC_RIVALMEMBER_ID
	FROM
		TREALDEAL a,
		vfundasset v,
		TCOMBI b,
		TENTRUSTDIRECTION c ,
		TCURRENCYRATE cc,
		toptionproperty o,
		tentrusts et,
		tinstructionstock tinsstk,
		tlabelinfo tlab,
		Tstockinfo d,
		TISSUER z,
		tfundinfo e ,
		tbondproperty h ,
		tinstruction ti,
		tentrustdirectiondetail wx,
		tstocktype sty ,
		tasset g,
		TFUTURESINFO tf ,
		TFUTUREKIND tfk ,
		(
		SELECT
			l_instr_date,
			l_daily_instruction_no,
			l_index_daily_modify,
			l_stock_serial_no,
			TO_NUMBER(substr(max(date_time), 1, 8)) l_affiliation_modify_date,
			TO_NUMBER(substr(max(date_time), 9, 15)) l_affiliation_modify_time,
			substr(max(date_time), 9, 15) l_affiliation_modify_status
		FROM
			(
			SELECT
				a.l_instr_date,
				a.l_daily_instruction_no,
				a.l_index_daily_modify,
				a.l_stock_serial_no,
				(a.l_date || a.l_time) date_time
			FROM
				taffstockbusiness a ) tt
		GROUP BY
			tt.l_instr_date,
			tt.l_daily_instruction_no,
			tt.l_index_daily_modify,
			tt.l_stock_serial_no) taffs ,
		(
		SELECT
			sum(te.en_deal_balance) en_total_deal_balance,
			te.l_entrust_serial_no,
			te.l_date
		FROM
			tetfrealdeal te
		GROUP BY
			te.l_entrust_serial_no,
			te.l_date) tr ,
		(
		SELECT
			s.l_serial_no l_serial_no,
			s.vc_branch_name vc_branch_name,
			b.VC_BROKER_NO,
			b.vc_broker_name
		FROM
			tbroker b,
			tsecuritiesbranch s
		WHERE
			b.vc_broker_no = s.vc_broker_no
			AND ((nvl(b.c_type, ''1'') = ''2''
				AND s.l_serial_no>0)
			OR (s.l_serial_no = 0))) vb2,
		(
		SELECT
			b.vc_broker_no,
			b.vc_broker_name,
			a.vc_seat_id,
			a.c_market_no
		FROM
			tbroker b,
			tseat a
		WHERE
			a.vc_company_no = b.vc_broker_no
			AND (nvl(b.c_type, ''1'') = ''1''
				OR b.vc_broker_no = ''0'')) vb1
	WHERE
		a.l_entrust_serial_no = et.l_entrust_serial_no (+)
		AND a.vc_inter_code = tf.vc_inter_code(+)
		AND cc.vc_currency_source = d.vc_trade_currency_no
		AND cc.vc_currency_target = e.vc_currency_no
		AND cc.l_set_no = e.l_set_no
		AND cc.l_date = a.l_date
		AND b.l_asset_id = g.l_asset_id
		AND g.L_SECURITIES_BRANCH_QH = vb2.l_serial_no(+)
		AND a.VC_REPORT_SEAT = vb1.VC_SEAT_ID(+)
		AND a.C_MARKET_NO = vb1.C_MARKET_NO(+)
		AND a.l_fund_id = e.l_fund_id
		AND a.l_date = v.l_date(+)
		AND a.l_fund_id = v.l_fund_id(+)
		AND a.l_date = o.l_date(+)
		AND a.vc_inter_code = o.vc_inter_code(+)
		AND d.c_market_no = sty.c_market_no
		AND d.c_stock_type = sty.c_stock_type
		AND tf.L_KIND_NO = tfk.L_KIND_NO(+)
		AND d.l_company_id = z.l_issuer_id(+)
		AND et.c_market_no = wx.c_market_no(+)
		AND et.c_entrust_direction = wx.c_entrust_direction(+)
		AND et.c_price_type = wx.c_price_type(+)
		AND a.l_basecombi_id = b.l_combi_id
		AND a.c_entrust_direction = c.c_entrust_direction
		AND a.c_market_no = c.c_market_no
		AND a.l_date = et.l_date(+)
		AND a.vc_inter_code = d.vc_inter_code
		AND a.l_date = h.l_date(+)
		AND a.vc_inter_code = h.vc_inter_code(+)
		AND a.l_date = tinsstk.l_date(+)
		AND a.l_daily_instruction_no = tinsstk.l_daily_instruction_no(+)
		AND a.l_index_daily_modify = tinsstk.l_index_daily_modify(+)
		AND a.C_ENTRUST_DIRECTION = tinsstk.C_ENTRUST_DIRECTION(+)
		AND a.l_basecombi_id = tinsstk.l_basecombi_id (+)
		AND a.c_invest_type = tinsstk.c_invest_type(+)
		AND tinsstk.c_amount_balance_flag(+) IN (''1'', ''2'', ''0'')
		AND tinsstk.l_daily_instruction_no = taffs.l_daily_instruction_no(+)
		AND tinsstk.l_index_daily_modify = taffs.l_index_daily_modify(+)
		AND tinsstk.l_stock_serial_no = taffs.l_stock_serial_no(+)
		AND tinsstk.l_date = taffs.l_instr_date(+)
		AND et.l_entrust_serial_no = tr.l_entrust_serial_no(+)
		AND et.l_date = tr.l_date(+)
		AND a.VC_INTER_CODE = tinsstk.VC_INTER_CODE(+)
		AND tlab.l_serial_no(+)= tinsstk.L_AFFILIATION
		AND a.l_date = ti.l_date(+)
		AND a.l_daily_instruction_no = ti.l_daily_instruction_no(+)
		AND a.l_index_daily_modify = ti.l_index_daily_modify(+)
		AND b.c_combi_status NOT IN (''2'', ''3'')
		-- AND a.C_VALID IN (''1'')
		AND nvl(et.C_ENTRUST_STATUS, ''7'') IN (''4'', ''6'', ''7'', ''8'', ''9'', ''a'')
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
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || d.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
		AND rownum <= 150000)
WHERE
	1 = 1
      ',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-realdeal');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-realdeal', 1, '交易日期', 'Y', 'MATCHDATE', NULL, 'L_DATE');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-realdeal', 2, '成交序号', 'Y', 'MATCHSNO', NULL, 'l_realdeal_serial_no');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-realdeal');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 1, '买卖类别', 'N', 'BSFLAG', 'c_entrust_direction', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 2, '清算速度', 'N', 'CLEAR_SPD', 'l_settle_speed', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 3, '组合编号', 'N', 'COMB_ID', 'l_basecombi_id', NULL, NULL, NULL);
-- INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 4, '托管席位', 'N', 'CTDN_SEAT', NULL, NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 5, '到期收益率(%)', 'N', 'DUE_YLD', 'en_bond_yield', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 6, '行权收益率(%)', 'N', 'EXEC_YLD', 'en_bond_yield_dprice', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 7, '投资类型', 'N', 'FNC_TOOL_CLASS', 'c_invest_type', NULL, NULL, NULL);
-- INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 8, '保证金', 'N', 'MARGIN', NULL, '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 9, '交易日期', 'Y', 'MATCHDATE', 'l_date', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 10, '成交序号', 'Y', 'MATCHSNO', 'l_realdeal_serial_no', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 11, '金额', 'N', 'MATCH_AMT', 'en_deal_balance', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 12, '交易所成交序号', 'N', 'MATCH_BUSI_SNO', 'vc_deal_no', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 13, '手续费', 'N', 'MATCH_FEE', 'en_fee_jy', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 14, '价格', 'N', 'MATCH_PRICE', 'EN_DEAL_PRICE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 15, '数量', 'N', 'MATCH_QTY', 'l_deal_amount', '2', NULL, NULL);
-- INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 16, '成交类型', 'N', 'MATCH_TYPE', NULL, NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 17, '市场', 'N', 'MKT_CODE', 'c_market_no', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 18, '委托号', 'N', 'ORD_SNO', 'l_entrust_serial_no', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 19, '产品编号', 'N', 'PRODUCT_ID', 'l_fund_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 20, '资产单元编号', 'N', 'PROJECT_ID', 'l_asset_id', NULL, NULL, NULL);
-- INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 21, '成交号码', 'N', 'REALTIME_MATCH_CODE', NULL, NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 22, '证券代码', 'N', 'SCR_CODE', 'vc_report_code', NULL, NULL, NULL);
-- INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 23, '股东账户', 'N', 'SECUID', 'vc_stockholder_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 23, '股东代码', 'N', 'SECUID', 'VC_STOCKHOLDER_ID', NULL, 'MKT_CODE=="003"?"HOLDER5":(MKT_CODE=="004" ? "HOLDER6" : SUB_BEFORE(SECUID,"_"))', NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 24, '投保标志', 'N', 'TRD_POSITION_TYPE', 'TRD_POSITION_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-realdeal', 25, '报盘席位', 'N', 'TRD_SEAT', 'vc_report_seat', NULL, NULL, NULL);