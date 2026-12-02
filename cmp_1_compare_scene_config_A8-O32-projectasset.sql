-- ICC 数据迁移核对工具：O32/A8 场景配置脚本 (MySQL 兼容版)
-- 说明：本脚本仅初始化 O32 产品资产查询场景配置。
-- 修改说明：
--   1. 移除 Oracle 专有函数 TO_CLOB()，MySQL 中直接使用字符串字面量
--   2. 将 Oracle q'[...]' 引用语法转换为 MySQL 标准单引号字符串（内部单引号转义为 ''）
--   3. 将 Oracle 字符串连接操作符 || 替换为 MySQL CONCAT() 函数
--   注意：TARGET_RESULT_SOURCE 中嵌入的 SQL 仍为 Oracle 语法（运行于 O32 Oracle 数据库），仅外层 DML 改为 MySQL 兼容


DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-projectasset');

INSERT INTO icc_compare_scene_config
(SCENE_CODE,SCENE_NAME,SOURCE_SYSTEM,SOURCE_TYPE,SOURCE_DATASOURCE,SOURCE_RESULT_SOURCE,SOURCE_INPUT_PARAM_PROCESSOR,SOURCE_OUTPUT_RESULT_PROCESSOR,TARGET_SYSTEM,TARGET_TYPE,TARGET_DATASOURCE,TARGET_RESULT_SOURCE,TARGET_INPUT_PARAM_PROCESSOR,TARGET_OUTPUT_RESULT_PROCESSOR,ENABLED_FLAG) VALUES
	 ('A8-O32-projectasset','单元资产查询','A8','BEX',NULL,'/api/queryProjectAsset','DefaultInputProcessor','DefaultOutputProcessor','O32','DB','O32','SELECT
	/*+ #HINT#67# */
	c.c_credit_asset C_CREDIT_ASSET,
	b.c_fund_type C_FUND_TYPE,
	(Nvl(a.en_accumulate_profit, 0) + Nvl(d.En_Today_Profit, 0)+ Nvl(a.EN_ACCUMULATE_PROFIT_GQ, 0)) EN_ACCUMULATE_PROFIT,
	nvl(d.EN_NET_GAIN, 0)+Nvl(d.En_Today_Profit_with_fee, 0) + Nvl(a.EN_NET_GAIN_GQ, 0) EN_ACCUMULATE_PROFIT_WITH_FEE,
	0 EN_ACC_PROFIT,
	0 EN_ACC_PROFIT_GP,
	0 EN_ACC_PROFIT_HG,
	0 EN_ACC_PROFIT_JJ,
	0 EN_ACC_PROFIT_QH,
	0 EN_ACC_PROFIT_QQ,
	0 EN_ACC_PROFIT_ZQ,
	0 EN_AFTER_SECFUT_MARGIN,
	a.en_asset_value EN_ALL_ASSET,
	a.en_asset_value + a.en_bond_interest EN_ALL_ASSET_QJ,
	0 EN_ASSET_JSSJJS_GROWTH_RATE,
	decode(a.en_asset_value_yesterday, 0, 0,
        (a.en_asset_value - a.en_asset_value_yesterday) / a.en_asset_value_yesterday * 100) EN_ASSET_RATIO,
	a.en_asset_share EN_ASSET_SHARE,
	0 EN_ASSET_TOTAL_VALUE_DIFF,
	decode(f.en_fund_value, 0, 0, a.en_asset_value * 100 / f.en_fund_value) EN_ASSET_VALUE_RATIO,
	a.en_asset_value - a.en_futures_balance - a.en_futures_asset EN_ASSET_XH,
	a.en_current_cash - a.EN_FUTURES_BALANCE - a.EN_BASIC_FROZEN_BALANCE -nvl(a.en_generalhg_deposit, 0) - nvl(a.EN_GOLD_EQUITY, 0) - nvl(a.en_prepay_balance_diff, 0)-nvl(a.en_returnswaps_balance, 0) - nvl(ad.en_account_deposit, 0) -nvl(tp.en_true_advance_balance, 0) EN_BANK_BALANCE,
	-- 第一次迁移核对，之后滚动后还原 a.en_begin_cash EN_BEGIN_CASH,
	a.en_begin_cash - a.en_begin_future_rights + a.EN_FUTURES_BALANCE AS EN_BEGIN_CASH    , 
	nvl(a.EN_BEGIN_PROFIT_RATIO, 0) * 100 EN_BEGIN_PROFIT_RATIO,
	decode(a.en_asset_value, 0, 0, a.en_bond_asset / a.en_asset_value) * 100 EN_BONDASSET_PER_VALUE,
	0 EN_BONDASSET_PER_VALUE_QJ,
	a.EN_BOND_ASSET EN_BOND_ASSET,
	nvl(absx.abs_asset, 0) EN_BOND_ASSET_ABS,
	nvl(absx.abs_cost, 0) EN_BOND_ASSET_EXABS,
	a.en_bond_asset + a.en_bond_interest EN_BOND_ASSET_QJ,
	0 EN_BOND_ASSET_QJ_RATIO,
	0 EN_BOND_ASSET_RATIO,
	Nvl(a.en_bond_asset, 0) - Nvl(a.en_bond_invest, 0) EN_BOND_FLOAT_PROFIT,
	0 EN_BOND_INTEREST,
	nvl(a.en_bond_invest, 0) EN_BOND_INVEST,
	decode(a.en_bond_asset, 0, 0,(a.en_bond_asset - a.en_bond_invest) / a.en_bond_asset) * 100 EN_BOND_LOST_RATIO,
	decode(nvl(a.en_principal_daily, 0), 0, 0,(a.en_asset_value - nvl(a.en_principal_daily, 0))* 100 / nvl(a.en_principal_daily, 0)) EN_BQSYL,
	a.en_buy_balance EN_BUY_BALANCE,
	0 EN_BUY_STOCK_VALUE,
	a.en_buy_unsettle_balance EN_BUY_UNSETTLE_BALANCE,
	a.en_current_cash - a.en_futures_deposit EN_CASH_NOFUTURES,
	nvl(d.en_ck_value, 0) EN_CK_VALUE,
	0 EN_CMM_TOTAL_MARGIN,
	decode(a.en_asset_value, 0, 0, a.en_current_cash / a.en_asset_value) * 100 EN_CURRENTCASH_PER_VALUE,
	a.en_current_cash EN_CURRENT_CASH,
	nvl(a.en_derivatives_asset, 0) EN_DERIVATIVES_ASSET,
	0 EN_DIVIDEND,
	nvl(d.dtzc, 0) EN_DTZC,
	0 EN_FLOAT_PROFIT,
	Nvl(a.EN_FUND_ASSET, 0) - Nvl(d.En_JJ_Invest, 0) EN_FLOAT_PROFIT_JJ,
	a.EN_FROZEN_BALANCE EN_FROZEN_BALANCE,
	decode(a.en_asset_value, 0, 0, a.en_fund_asset / a.en_asset_value) * 100 EN_FUNDASSET_PER_VALUE,
	0 EN_FUNDASSET_PER_VALUE_QJ,
	a.en_fund_asset EN_FUND_ASSET,
	a.en_fund_asset - nvl(d.en_hbjj_value, 0) EN_FUND_ASSET1,
	a.en_fund_asset - nvl(d.en_hbjj_value, 0) - nvl(d.en_zqjj_value, 0) EN_FUND_ASSET2,
	0 EN_FUND_ASSET_RATIO,
	f.en_fund_value EN_FUND_VALUE,
	0 EN_FUTURESACCT_ASSET,
	a.en_futures_asset EN_FUTURES_ASSET,
	a.en_futures_balance EN_FUTURES_BALANCE,
	0 EN_FUTURES_BALANCE_SECFUT,
	decode((a.en_stock_asset + a.EN_WARRANT_ASSET), 0, 0, (Nvl(d.Ktzc, 0) - nvl(d.DTzc, 0)) /(a.en_stock_asset + a.EN_WARRANT_ASSET) * 100) EN_FUTURES_DC_RATIO,
	a.en_futures_deposit EN_FUTURES_DEPOSIT,
	a.en_futures_balance - a.en_futures_deposit - a.en_futures_prepare EN_FUTURES_ENABLE,
	decode(a.en_futures_balance, 0, 0, a.en_futures_deposit / a.en_futures_balance * 100) EN_FUTURES_OCCUPY_RATIO,
	0 EN_FUTURES_PREPARE,
	decode((a.en_stock_asset + nvl(d.DTzc, 0) + a.EN_WARRANT_ASSET), 0, 0,
        Nvl(d.Ktzc, 0) / (a.en_stock_asset + nvl(d.DTzc, 0) + a.EN_WARRANT_ASSET) * 100) EN_FUTURES_STOCK_RATIO,
	0 EN_GOLD_BALANCE,
	0 EN_GOODS_OCCOPY_RATIO,
	0 EN_GUOZHAI_BALANCE,
	0 EN_GURANTEESECFUT_BALANCE,
	nvl(d.en_hbjj_value, 0) EN_HBJJ_VALUE,
	decode(a.en_asset_value, 0, 0, a.en_hg_asset / a.en_asset_value) * 100 EN_HGASSET_PER_VALUE,
	0 EN_HGASSET_PER_VALUE_QJ,
	a.EN_HG_ASSET EN_HG_ASSET,
	0 EN_HG_ASSET_RATIO,
	0 EN_INVEST,
	0 EN_INVEST_WITH_FEE,
	decode(a.en_asset_value, 0, 0, (a.en_stock_asset + a.en_fund_asset) / a.en_asset_value) * 100 EN_JJ_AND_GP_DIV_JZ,
	nvl(d.en_jj_invest, 0) EN_JJ_INVEST,
	nvl(d.ktzc, 0) EN_KTZC,
	0 EN_LEFT_UNFROZEN_BALANCE,
	a.en_nav EN_NAV,
	CASE
		WHEN b.c_fund_type = ''2''
		AND b.c_invest_direction = ''1'' THEN
    decode(a.en_nav_yesterday, 0, 0, (a.en_nav - a.en_nav_yesterday)/ a.en_nav_yesterday * 100)
		ELSE decode((a.en_nav_yesterday - a.En_Unit_Dividends), 0, 0,(a.en_nav - a.en_nav_yesterday + a.En_Unit_Dividends)/(a.en_nav_yesterday - a.En_Unit_Dividends) * 100)
	END EN_NAV_RATIO,
	a.en_nav_yesterday EN_NAV_YESTERDAY,
	decode(a.en_asset_value, 0, 0, a.EN_OPTION_ASSET / a.en_asset_value) * 100 EN_OPTIONASSET_PER_VALUE,
	a.EN_OPTION_ASSET EN_OPTION_ASSET,
	0 EN_OPTION_ASSET_RATIO,
	a.en_other_asset EN_OTHER_ASSET,
	a.en_other_asset - nvl(d.en_ck_value, 0) EN_OTHER_ASSET1,
	0 EN_OTHER_ASSET_RATIO,
	a.en_payable EN_PAYABLE,
	0 EN_PICKUPENABLE_BALANCE,
	a.EN_PREBUY_BALANCE EN_PREBUY_BALANCE,
	nvl(a.en_prepay_balance_diff, 0) EN_PREPAY_BALANCE_DIFF,
	a.en_presale_balance EN_PRESALE_BALANCE,
	a.en_principal_accrual EN_PRINCIPAL_ACCRUAL,
	CASE
		WHEN nvl(c.c_credit_asset, ''0'') = ''3'' THEN a.en_current_cash
		ELSE 0
	END EN_QQOPTION_ASSET,
	decode(a.en_asset_value, 0, 0, a.en_other_asset / a.en_asset_value) * 100 EN_QTASSET_PER_VALUE,
	0 EN_QTASSET_PER_VALUE_QJ,
	decode(a.en_asset_value, 0, 0, a.en_warrant_asset / a.en_asset_value) * 100 EN_QZASSET_PER_VALUE,
	0 EN_QZASSET_PER_VALUE_QJ,
	0 EN_REAL_ENABLEBALANCE,
	a.en_receivable EN_RECEIVABLE,
	a.EN_SALE_BALANCE EN_SALE_BALANCE,
	0 EN_SALE_STOCK_VALUE,
	a.en_sale_unsettle_balance EN_SALE_UNSETTLE_BALANCE,
	0 EN_SPIF_TOTAL_MARGIN,
	decode(a.en_asset_value, 0, 0, a.en_stock_asset / a.en_asset_value) * 100 EN_STOCKASSET_PER_VALUE,
	0 EN_STOCKASSET_PER_VALUE_QJ,
	a.en_stock_asset EN_STOCK_ASSET,
	0 EN_STOCK_ASSET_RATIO,
	Nvl(a.en_stock_asset, 0) - Nvl(a.en_stock_invest, 0) EN_STOCK_FLOAT_PROFIT,
	nvl(a.en_stock_invest, 0) EN_STOCK_INVEST,
	decode(a.en_stock_asset, 0, 0,(a.en_stock_asset - a.en_stock_invest) / a.en_stock_asset) * 100 EN_STOCK_LOST_RATIO,
	0 EN_T0_INSUSABLE_CASH,
	0 EN_T0_INSUSABLE_PER_DYZC,
	0 EN_T0_INSUSABLE_PER_JJZC,
	0 EN_T0_INSUSABLE_RJ,
	0 EN_T0_USABLE_CASH,
	0 EN_T0_USABLE_CASH_WITHOUT_T1,
	0 EN_T0_USABLE_PER_DYZC,
	0 EN_T0_USABLE_PER_JJZC,
	0 EN_T0_USABLE_RJ,
	a.en_t1_frozen_balance EN_T1_FROZEN_BALANCE,
	0 EN_T1_INSUSABLE_CASH,
	0 EN_T1_INSUSABLE_PER_DYZC,
	0 EN_T1_INSUSABLE_PER_JJZC,
	0 EN_T1_INSUSABLE_RJ,
	a.en_t1_temp_frozen_balance EN_T1_TEMP_FROZEN_BALANCE,
	0 EN_T1_USABLE_CASH,
	0 EN_T1_USABLE_PER_DYZC,
	0 EN_T1_USABLE_PER_JJZC,
	0 EN_T1_USABLE_RJ,
	0 EN_T2_INSTR_USABLE_CASH,
	0 EN_T2_INSTR_USABLE_CASH_O,
	0 EN_T2_USABLE_CASH,
	0 EN_T2_USABLE_CASH_O,
	a.en_temp_frozen_balance EN_TEMP_FROZEN_BALANCE,
	a.en_temp_unfrozen_balance EN_TEMP_UNFROZEN_BALANCE,
	0 EN_TF_TOTAL_MARGIN,
	0 EN_TODAY_MOVE_PROFIT_STOCK,
	nvl(d.EN_TODAY_PROFIT_SUM, 0) EN_TODAY_PROFIT,
	0 EN_TODAY_PROFIT_BJSHG,
	(nvl(a.en_accumulate_profit, 0) + nvl(d.en_today_profit, 0)) + nvl(d.en_float_profit, 0)  EN_TOTAL_PROFIT,
	0 EN_TOTAL_PROFIT_BJSHG,
	decode(nvl(a.en_principal_daily, 0), 0, 0,(a.en_asset_value - nvl(a.en_principal_daily, 0))* 100 / nvl(a.en_principal_daily, 0)) + nvl(a.EN_BEGIN_PROFIT_RATIO, 0) * 100 EN_TOTAL_PROFIT_RATIO,
	CASE
		WHEN (nvl(d.en_buy_stock_value, 0) + nvl((SELECT EN_STOCK_ASSET
       FROM thismidassetday v , tsysteminfo tsys
      WHERE v.l_date = tsys.l_lastinit_date AND v.l_asset_id = a.l_asset_id),
     0) ) = 0 THEN
     0
		ELSE
     (nvl(a.en_stock_asset, 0) + nvl(d.en_sale_stock_value, 0)+ nvl(d.en_gptoday_dividend, 0) - nvl(d.en_buy_stock_value, 0) -
     nvl((SELECT EN_STOCK_ASSET FROM thismidassetday v , tsysteminfo tsys  WHERE v.l_date = tsys.l_lastinit_date AND v.l_asset_id = a.l_asset_id ),
     0))* 100 / (nvl(d.en_buy_stock_value, 0) + nvl((SELECT EN_STOCK_ASSET
       FROM thismidassetday v , tsysteminfo tsys
      WHERE v.l_date = tsys.l_lastinit_date AND v.l_asset_id = a.l_asset_id),
     0))
	END EN_TOTAL_STOCK_RATIO,
	a.en_total_unit_dividends EN_TOTAL_UNIT_DIVIDENDS,
	nvl(a.en_total_yj, 0) EN_TOTAL_YJ,
	nvl(tp.en_true_advance_balance, 0) EN_TRUE_ADVANCE_BALANCE,
	0 EN_TURN_INVEST,
	a.EN_UNFROZEN_BALANCE EN_UNFROZEN_BALANCE,
	a.en_unit_dividends EN_UNIT_DIVIDENDS,
	0 EN_UNIT_PROFIT_TODAY,
	0 EN_USABLE_BALANCE,
	a.en_stock_asset + a.en_bond_asset + a.en_fund_asset + a.en_warrant_asset +
      a.en_hg_asset + a.en_other_asset EN_VALUE_WITHOUTFUTURE,
	a.en_warrant_asset EN_WARRANT_ASSET,
	0 EN_WARRANT_ASSET_RATIO,
	0 EN_ZJ_BALANCE,
	nvl(d.en_zqjj_value, 0) EN_ZQJJ_VALUE,
	a.l_asset_id L_ASSET_ID,
	a.l_date L_DATE,
	a.l_fund_id L_FUND_ID,
	nvl(b.l_net_price_digits, 4) L_NET_PRICE_DIGITS,
	0 T1_INSTR_USABLE_CASHBANK,
	0 T1_INSTR_USABLE_CASHEXCHANGE,
	0 T1_USABLE_CASHBANK,
	0 T1_USABLE_CASHEXCHANGE,
	c.vc_asset_name VC_ASSET_NAME,
	c.vc_asset_no VC_ASSET_NO,
	vc.VC_BRANCH_NAME VC_BRANCH_NAME,
	c.VC_CAPITAL_ACCOUNT VC_CAPITAL_ACCOUNT,
	c.VC_CAPITAL_ACCOUNT_QH VC_CAPITAL_ACCOUNT_QH,
	t.vc_currency_name VC_CURRENCY_NAME,
	b.vc_fund_code VC_FUND_CODE,
	'' '' VC_FUND_MANAGERS,
	b.vc_fund_name VC_FUND_NAME,
	'' '' VC_GROUPTYPE_NAME,
	'' '' VC_GROUP_NAME,
	'' '' VC_QRY_GROUP_NAME,
    a.vc_currency_no VC_CURRENCY_NO
FROM
	vASSETDAY a ,
	(
	SELECT
		a.l_asset_id,
		sum(sf_account_deposit(a.l_fund_id, a.l_asset_id, ''2'', a.l_date, a.vc_currency_no, ''0'', ''0'', 99991231, ''0'', ''99991231'', 0) *
    nvl(d.en_mid_price / decode(d.l_unit_amount, 0, 1, d.l_unit_amount), 1)) en_account_deposit
	FROM
		TASSETDAY a,
		tfundinfo b,
		tasset c,
		tcurrencyrate d
	WHERE
		a.l_fund_id = b.l_fund_id
		AND a.l_asset_id = c.l_asset_id
		AND a.l_date = d.l_date
		AND a.vc_currency_no = d.vc_currency_source
		AND b.vc_currency_no = d.vc_currency_target
		AND ((b.l_set_no = d.l_set_no
			AND
           d.vc_currency_source NOT IN (''HK1'', ''HK2''))
			OR
          (b.l_ggt_set_no = d.l_set_no
				AND
           d.vc_currency_source IN (''HK1'', ''HK2'')))
			AND c.c_asset_status NOT IN (''2'', ''3'')
				AND (
				SELECT
					count(*)
				FROM
					TOPFUNDRIGHT
				WHERE
					TOPFUNDRIGHT.l_asset_id = a.L_asset_id
					AND TOPFUNDRIGHT.c_layer = ''2''
					AND TOPFUNDRIGHT.l_operator_no = 1000
					AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
			GROUP BY
				a.l_asset_id) ad,
	TFUNDINFO b,
	TASSET c,
	vfundasset f,
	tcurrencyinfo t,
	(
	SELECT
		a.l_date,
		a.l_min_asset_id l_asset_id,
		sum(en_true_advance_balance) en_true_advance_balance
	FROM
		tmidnetyfcaptialtemp a,
		tasset c,
		tfundinfo b
	WHERE
		a.l_min_asset_id = c.l_asset_id
		AND c.l_fund_id = b.l_fund_id
		AND c.c_asset_status NOT IN (''2'', ''3'')
			AND (
			SELECT
				count(*)
			FROM
				TOPFUNDRIGHT
			WHERE
				TOPFUNDRIGHT.l_asset_id = c.L_asset_id
				AND TOPFUNDRIGHT.c_layer = ''2''
				AND TOPFUNDRIGHT.l_operator_no = 1000
				AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
		GROUP BY
			a.l_date,
			a.l_min_asset_id) tp,
	(
	SELECT
		s.l_serial_no l_serial_no,
		s.vc_branch_name vc_branch_name
	FROM
		tbroker b,
		tsecuritiesbranch s
	WHERE
		b.vc_broker_no = s.vc_broker_no
		AND ((nvl(b.c_type, ''1'') = ''2''
			AND s.l_serial_no>0)
		OR (s.l_serial_no = 0))) vc,
	(
	SELECT
		a.l_date,
		a.l_asset_id ,
		Sum(CASE
               WHEN (a.c_Position_Flag = ''2'') AND (b.c_asset_class = ''9'') THEN
                a.l_Current_Amount * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') * Sf_Currency_Rate(a.l_Date,
      b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No) ELSE 0 END) KTZC,
		sum((CASE WHEN a.vc_inter_code IN
                    (''860860CW'', ''870870CW'', ''880880CW'', ''890890CW'') THEN
                a.l_current_amount * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'')
               ELSE 0 END) * sf_currency_rate(a.l_date, b.VC_TRADE_CURRENCY_NO,
                 d.vc_currency_no, d.l_fund_id, d.l_set_no)) EN_CK_VALUE,
		sum(CASE WHEN (b.c_asset_class = ''9'' AND a.c_Position_Flag = ''1'') THEN
                a.l_Current_Amount * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') * Sf_Currency_Rate(a.l_Date,
                 b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No) ELSE 0 END) DTZC,
		sum(CASE WHEN b.c_asset_class = ''2'' THEN nvl(f.en_today_dividend, 0) ELSE 0 END) EN_GPTODAY_DIVIDEND,
		sum(CASE WHEN b.c_asset_class = ''9'' THEN nvl(a.EN_TODAY_PROFIT, 0)ELSE 0 END ) EN_TODAY_PROFIT_SUM,
		sum((CASE WHEN b.c_asset_class = ''3'' THEN
                a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee - a.l_sale_amount * (CASE
            WHEN a.l_current_amount + a.l_sale_amount = 0 THEN 0 ELSE
         (a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) / (a.l_current_amount + a.l_sale_amount)
          END) ELSE 0 END) * sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no,
              a.l_fund_id, d.l_set_no)) EN_BOND_INVEST,
		sum(CASE
               WHEN (b.c_asset_class = ''5'') OR (b.c_stock_type IN (''8'', ''9'')) OR (abs(a.l_current_amount) = 0 ) OR ((a.l_current_amount + a.l_sale_amount) = 0) THEN 0 ELSE (CASE
                  WHEN b.c_asset_class = ''9'' THEN
                   ((round(abs(a.l_current_amount) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') , 2)) - a.en_current_cost) *
                   decode(a.c_position_flag, 1, 1, -1)
                   WHEN b.c_asset_class = ''a'' AND b.c_market_no = ''9'' AND ''0'' = ''1'' THEN
                   ((round(abs(a.l_current_amount) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') , 2)) - a.en_current_cost) *
                   decode(a.c_position_flag, ''g'', 1, -1)
                  ELSE round((abs(a.l_Current_Amount-decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') +
          (CASE WHEN decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0
          THEN decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) * sf_get_discount_price(a.l_date, d.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, d.c_value_class, d.c_long_stop_type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, d.c_inactive_type, b.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END ) )*
          sf_Currency_Rate_GZ(a.l_Date, b.vc_trade_currency_no, d.Vc_Currency_No, a.l_fund_id, d.l_Set_No) , 2) - (CASE WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0 WHEN b.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsus.en_untransfered_invest + tsus.en_buy_balance +
               tsus.EN_BUY_FEE),
               nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) - a.l_sale_amount * (CASE
          WHEN (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,
                nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0) * sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.EN_BUY_FEE,(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) - a.l_sale_amount * (CASE
         WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(
a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
       END) END)
                END) END) EN_FLOAT_PROFIT,
		Sum(nvl(tsus.en_net_gain, nvl(a.en_net_gain, 0)* sf_Currency_Rate_GZ(a.l_Date, b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, a.l_fund_id, d.l_Set_No))) EN_NET_GAIN,
		Sum(CASE
               WHEN (b.c_stock_type IN (''8'', ''9'') OR b.c_asset_class = ''5'') THEN 0
               WHEN (b.c_asset_class = ''9'') OR (b.c_asset_class = ''a'' AND b.c_market_no = ''9'' AND ''0'' = ''1'') THEN nvl(a.En_Today_Profit, 0) ELSE (CASE
        WHEN nvl(tsus.l_Sale_Amount, a.l_Sale_Amount) = 0 THEN 0 ELSE (nvl(tsus.En_Sale_Balance - tsus.En_Sale_Fee, a.En_Sale_Balance - a.En_Sale_Fee))*
    (CASE WHEN b.vc_trade_currency_no IN (''HK1'', ''HK2'') THEN 1 ELSE sf_Currency_Rate_GZ(a.l_Date, b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, a.l_fund_id, d.l_Set_No) END )-
    nvl(tsus.l_Sale_Amount, a.l_Sale_Amount) * ( CASE
          WHEN b.c_asset_class IN (''2'', ''4'') THEN
            (CASE
          WHEN (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,
                nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0)* sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0)* sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE
        (CASE
         WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) * sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
       END) END) END) END ) EN_TODAY_PROFIT,
		Sum(CASE WHEN (b.c_stock_type IN (''8'', ''9'') OR b.c_asset_class = ''5'') THEN 0
                  WHEN (b.c_asset_class = ''9'') OR (b.c_asset_class = ''a'' AND b.c_market_no = ''9'' AND ''0'' = ''1'')
                  THEN nvl(a.En_Today_Profit, 0) - (Nvl(a.En_Real_Buy_Fee, 0) + Nvl(a.En_Real_Sale_Fee, 0))
                  ELSE ((CASE WHEN nvl(tsus.l_Sale_Amount, a.l_Sale_Amount) = 0 THEN 0
                  ELSE (nvl(tsus.En_Sale_Balance, a.En_Sale_Balance) - nvl(tsus.En_real_Sale_Fee, nvl(a.En_real_Sale_Fee, 0)) )*(CASE WHEN b.vc_trade_currency_no IN (''HK1'', ''HK2'') THEN 1 ELSE sf_Currency_Rate_GZ(a.l_Date, b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, a.l_fund_id, d.l_Set_No) END )
                  - nvl(tsus.l_Sale_Amount, a.l_Sale_Amount) * ( CASE
          WHEN b.c_asset_class IN (''2'', ''4'') THEN
            (CASE
          WHEN (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (nvl(tsus.En_Real_Cost + tsus.en_buy_balance +
                tsus.EN_real_BUY_FEE,
                nvl(a.En_Real_Cost + a.en_buy_balance + a.EN_real_BUY_FEE,
                    0)* sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0)* sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE
        (CASE
         WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          nvl(tsus.En_Real_Cost + tsus.en_buy_balance +
                tsus.EN_real_BUY_FEE,(a.En_Real_Cost +
          a.en_buy_balance +
          a.EN_real_BUY_FEE) * sf_Currency_Rate_GZ(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no, d.l_fund_id, d.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
       END) END) END)) END ) EN_TODAY_PROFIT_WITH_FEE,
		nvl(sum((CASE WHEN b.c_asset_class = ''2'' THEN a.en_buy_balance
   ELSE 0 END) * Sf_Currency_Rate_GZ(a.l_Date, b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No)), 0) EN_BUY_STOCK_VALUE,
		sum((CASE
               WHEN sf_is_includeachar(b.vc_mixed_type, ''2'') = 1 THEN
                a.l_current_amount * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') ELSE 0
             END) * sf_currency_rate_gz(a.l_date, b.VC_TRADE_CURRENCY_NO,
               d.vc_currency_no, d.l_fund_id, d.l_set_no)) EN_HBJJ_VALUE,
		nvl(sum((CASE WHEN b.c_asset_class = ''2'' THEN
        a.en_sale_balance ELSE 0 END) * Sf_Currency_Rate_GZ(a.l_Date, b.VC_TRADE_CURRENCY_NO,
          d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No)), 0) EN_SALE_STOCK_VALUE,
		sum((CASE
               WHEN sf_is_includeachar(b.vc_mixed_type, ''9'') = 1 THEN
                a.l_current_amount * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') ELSE
                0 END) * sf_currency_rate_gz(a.l_date, b.VC_TRADE_CURRENCY_NO, d.vc_currency_no,
                                     d.l_fund_id, d.l_set_no)) EN_ZQJJ_VALUE,
		sum(CASE WHEN b.c_asset_class = ''2'' AND nvl(tsus.l_Current_Amount, a.l_Current_Amount)<> 0 THEN
     nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee,
     a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) - nvl(tsus.l_sale_amount, a.l_sale_amount) * (CASE
     WHEN nvl(tsus.l_current_amount + tsus.l_sale_amount, a.l_current_amount + a.l_sale_amount-decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) = 0 THEN 0 ELSE
     nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee,
     a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee-nvl(a.en_res_untransfered_invest, 0)) / nvl(tsus.l_current_amount + tsus.l_sale_amount,
     a.l_current_amount + a.l_sale_amount-decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END) ELSE 0 END) EN_STOCK_INVEST,
		sum(CASE WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0 WHEN b.c_asset_class = ''4'' THEN
     nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee,
     a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) - nvl(tsus.l_sale_amount, a.l_sale_amount) * (CASE
     WHEN nvl(tsus.l_current_amount + tsus.l_sale_amount, a.l_current_amount + a.l_sale_amount-decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) = 0 THEN 0 ELSE
     nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee,
     a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee-nvl(a.en_res_untransfered_invest, 0)) / nvl(tsus.l_current_amount + tsus.l_sale_amount,
     a.l_current_amount + a.l_sale_amount-decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END) ELSE 0 END) EN_JJ_INVEST
	FROM
		TBONDPROPERTY h,
		toptionproperty o,
		TSPECSTOCK f,
		tsettleunitstock tsus,
		TUNITSTOCK a,
		tstockinfo b,
		tfundinfo d
	WHERE
		1 = 1
		AND a.vc_inter_code = h.vc_inter_code(+)
		AND a.vc_inter_code = o.vc_inter_code(+)
		AND a.l_unit_id = f.l_unit_id(+)
		AND a.VC_INTER_CODE = TSUS.VC_INTER_CODE(+)
		AND a.L_BASECOMBI_ID = TSUS.L_BASECOMBI_ID(+)
		AND a.VC_STOCKHOLDER_ID = TSUS.VC_STOCKHOLDER_ID(+)
		AND a.VC_BIND_SEAT = TSUS.VC_BIND_SEAT(+)
		AND a.C_INVEST_TYPE = TSUS.C_INVEST_TYPE(+)
		AND a.C_POSITION_FLAG = TSUS.C_POSITION_FLAG(+)
		AND a.vc_inter_code = b.vc_inter_code
		AND a.l_fund_id = d.l_fund_id
		AND (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_asset_id = a.L_asset_id
			AND TOPFUNDRIGHT.c_layer = ''2''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
			AND a.C_POSITION_FLAG NOT IN (''i'', ''j'', ''e'', ''f'', ''m'')
				AND a.C_POSITION_FLAG NOT IN (''5'', ''6'', ''7'', ''c'', ''d'')
			GROUP BY
				a.l_date,
				a.l_asset_id )d,
	(
	SELECT
		a.l_date,
		a.l_asset_id,
		nvl(sum(round(case
			when b.c_asset_class = ''3''
				and sf_is_includeachar(b.vc_mixed_type, ''6'') = 1
				and a.c_position_flag not in (''9'', ''a'')
				and a.l_current_amount <> 0
			then decode(a.c_position_flag, ''6'', -1, 1) * a.l_current_amount
				* sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'')
				* sf_currency_rate_gz(a.l_date, b.vc_trade_currency_no, d.vc_currency_no, d.l_fund_id, d.l_set_no)
			else 0 end, 2)), 0) abs_asset,
		nvl(sum(round(case
			when b.c_asset_class = ''3''
				and sf_is_includeachar(b.vc_mixed_type, ''6'') = 1
				and a.c_position_flag not in (''9'', ''a'')
				and a.l_current_amount <> 0
			then decode(a.c_position_flag, ''6'', -1, 1)
				* (nvl(a.en_untransfered_invest, 0) + nvl(a.en_buy_balance, 0) + nvl(a.en_buy_fee, 0)
				   - case when (a.l_current_amount + a.l_sale_amount) = 0 then 0
				          else (nvl(a.en_untransfered_invest, 0) + nvl(a.en_buy_balance, 0) + nvl(a.en_buy_fee, 0))
				               / (a.l_current_amount + a.l_sale_amount) * a.l_sale_amount end)
				* sf_currency_rate_gz(a.l_date, b.vc_trade_currency_no, d.vc_currency_no, d.l_fund_id, d.l_set_no)
			else 0 end, 2)), 0) abs_cost
	FROM
		tunitstock a,
		tstockinfo b,
		tfundinfo d
	WHERE
		a.vc_inter_code = b.vc_inter_code
		AND b.l_date = a.l_date
		AND a.l_fund_id = d.l_fund_id
	GROUP BY
		a.l_date,
		a.l_asset_id) absx
WHERE
	1 = 1
	AND a.l_date = absx.l_date(+)
	AND a.l_asset_id = absx.l_asset_id(+)
	AND a.l_asset_id = ad.l_asset_id(+)
	AND a.l_fund_id = b.l_fund_id
	AND a.l_fund_id = c.l_fund_id
	AND a.l_asset_id = c.l_asset_id
	AND a.l_asset_id = d.l_asset_id(+)
	AND f.l_fund_id = a.l_fund_id
	AND a.vc_currency_no = t.vc_currency_no(+)
	AND a.l_asset_id = tp.l_asset_id(+)
	AND a.l_date = tp.l_date(+)
	AND c.L_SECURITIES_BRANCH_QH = vc.l_serial_no(+)
	AND c.c_asset_status NOT IN (''2'', ''3'')
	-- AND (
	-- SELECT
	-- 	count(*)
	-- FROM
	-- 	TOPFUNDRIGHT
	-- WHERE
	-- 	TOPFUNDRIGHT.l_asset_id = a.L_asset_id
	-- 	AND TOPFUNDRIGHT.c_layer = ''2''
	-- 	AND TOPFUNDRIGHT.l_operator_no = 1000
	-- 	AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
	AND rownum <= 150000
','DefaultInputProcessor','DefaultOutputProcessor','Y');


DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-projectasset');
INSERT INTO icc_compare_param
(SCENE_CODE, FIELD_SN, IS_SHOW_PARAM, FIELD_NAME, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD)
VALUES('A8-O32-projectasset', 1, 'Y', '业务日期', 'busidate', NULL, 'L_DATE');
INSERT INTO icc_compare_param
(SCENE_CODE, FIELD_SN, IS_SHOW_PARAM, FIELD_NAME, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD)
VALUES('A8-O32-projectasset', 2, 'Y', '产品编号', 'product_id', NULL, 'L_FUND_ID');
INSERT INTO icc_compare_param
(SCENE_CODE, FIELD_SN, IS_SHOW_PARAM, FIELD_NAME, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD)
VALUES('A8-O32-projectasset', 3, 'Y', '资产单元', 'project_id', NULL, 'L_ASSET_ID');


DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-projectasset');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 1, 'Y', '资产单元编号', 'PROJECT_ID', 'l_asset_id', NULL, NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 2, 'Y', '货币类型', 'CCY_TYPE', 'vc_currency_no', NULL, NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 3, 'N', '资产支持证券资产', 'ABS_ASSET', 'EN_BOND_ASSET_ABS', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 4, 'N', '资产支持证券成本', 'ABS_COST', 'EN_BOND_ASSET_EXABS', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 5, 'N', '债券资产', 'BOND_ASSET', 'EN_BOND_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 6, 'N', '债券成本', 'BOND_COST', 'EN_BOND_INVEST', '2', NULL, 'EN_BOND_INVEST-EN_BOND_ASSET_ABS');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 7, 'N', '回购资产', 'BUYBACK_ASSET', 'EN_HG_ASSET', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-projectasset', 8, 'N', '现金资产', 'CASH_ASSET', 'EN_CASH_NOFUTURES', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 9, 'N', '期初现金余额', 'CASH_BEGIN_AMT', 'EN_BEGIN_CASH', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 10, 'N', '基金资产', 'FUND_ASSET', 'EN_FUND_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 11, 'N', '基金成本', 'FUND_COST', 'EN_JJ_INVEST', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 12, 'N', '期权合约市值', 'OPT_MKT_VAL', 'EN_OPTION_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 13, 'N', '期权权益', 'OP_RIGHT_BAL', 'EN_QQOPTION_ASSET', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-projectasset', 14, 'N', '其它资产', 'OTH_ASSET', 'EN_OTHER_ASSET', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-projectasset', 16, 'N', '资产单元净资产', 'PROJECT_NETASSET', 'EN_ASSET_XH', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 17, 'N', '累计实现盈亏', 'TOTAL_PROFIT', 'EN_ACCUMULATE_PROFIT', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 19, 'N', '股票资产', 'STK_ASSET', 'EN_STOCK_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 20, 'N', '股票成本', 'STK_COST', 'EN_STOCK_INVEST', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-projectasset', 21, 'N', '当前现金余额', 'T1_CASH_BAL', 'EN_CURRENT_CASH', '2', NULL, NULL);
 INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 22, 'N', '当日买入金额', 'TD_BUYAMT', 'EN_BUY_BALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 23, 'N', '当日卖出金额', 'TD_SELLAMT', 'EN_SALE_BALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-projectasset', 24, 'N', '权证资产', 'WARRANT_ASSET', 'EN_WARRANT_ASSET', '2', NULL, NULL);