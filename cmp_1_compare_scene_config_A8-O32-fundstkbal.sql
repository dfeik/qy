-- ICC 数据迁移核对工具：O32/A8 场景配置脚本 (MySQL 兼容版)
-- 说明：本脚本仅初始化 O32 产品持仓查询场景配置。
-- 修改说明：
--   1. 移除 Oracle 专有函数 TO_CLOB()，MySQL 中直接使用字符串字面量
--   2. 将 Oracle q'[...]' 引用语法转换为 MySQL 标准单引号字符串（内部单引号转义为 ''）
--   3. 将 Oracle 字符串连接操作符 || 替换为 MySQL CONCAT() 函数
--   注意：TARGET_RESULT_SOURCE 中嵌入的 SQL 仍为 Oracle 语法（运行于 O32 Oracle 数据库），仅外层 DML 改为 MySQL 兼容


DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-fundstkbal');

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
      'A8-O32-fundstkbal',
      '产品持仓查询',
      'A8',
      'BEX',
      NULL,
      '/api/queryFundStkBal',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      CONCAT(
          'select * from (SELECT
	/*+ #HINT#64# */
	z.C_APPRAISE C_APPRAISE,
	d.c_asset_class C_ASSET_CLASS,
	'' '' C_ATTORN_TYPE,
	h.c_basic_rate_type C_BASIC_RATE_TYPE,
	(
	SELECT
		CASE
			WHEN count(DISTINCT tb.c_bonus_type) <= 1 THEN min(tb.c_bonus_type)
			ELSE ''-1''
		END c_bonus_type
	FROM
		tfundbonusoption tb
	WHERE
		a.l_fund_id = tb.l_fund_id
		AND a.c_invest_type = tb.c_invest_type
		AND a.vc_inter_code = tb.vc_inter_code) C_BONUS_TYPE,
	h.c_inside_appraise C_INSIDE_APPRAISE,
	h.c_investor_operation_type C_INVESTOR_OPERATION_TYPE,
	CASE
		WHEN a.c_invest_type NOT IN (''1'', ''2'', ''3'') THEN ''01''
		ELSE ''0'' || a.c_invest_type
	END C_INVEST_TYPE,
	z.c_inside_appraise C_ISSUER_INSIDE_APPRAISE,
	z.c_outer_appraise C_ISSUER_OUTER_APPRAISE,
	'' '' C_IS_NXT,
	(CASE
		WHEN d.C_MARKET_NO = ''1'' THEN ''001''
		WHEN d.C_MARKET_NO = ''2'' THEN ''002''
		WHEN d.C_MARKET_NO = ''3'' THEN ''011''
		WHEN d.C_MARKET_NO = ''4'' THEN ''009''
		WHEN d.C_MARKET_NO = ''5'' THEN ''003''
		WHEN d.C_MARKET_NO = ''6'' THEN ''004''
		WHEN d.C_MARKET_NO = ''7'' THEN ''007''
		WHEN d.C_MARKET_NO = ''9'' THEN ''010''
		WHEN d.C_MARKET_NO = ''j'' THEN ''006''
		WHEN d.C_MARKET_NO = ''k'' THEN ''012''
		WHEN d.C_MARKET_NO = ''n'' THEN ''015''
		WHEN d.C_MARKET_NO = ''o'' THEN ''016''
		WHEN d.C_MARKET_NO = ''r'' THEN ''018''
		ELSE ''001''
	END) C_MARKET_NO,
	'' '' C_NET_PRICE,
	'' '' C_OTHER_APPRAISE_FOUR,
	'' '' C_OTHER_APPRAISE_THREE,
	h.c_outer_appraise C_OUTER_APPRAISE,
	(CASE
		WHEN d.C_ASSET_CLASS = ''3''
			AND instr(d.VC_MIXED_TYPE, ''6'')>0 THEN
     z1.C_OUTER_APPRAISE1
			ELSE z.C_OUTER_APPRAISE1
		END) C_OUTER_APPRAISE1,
	h.c_pay_capital_type C_PAY_CAPITAL_TYPE,
	h.c_pay_interest_type C_PAY_INTEREST_TYPE,
	CASE
		a.c_position_flag 
		WHEN ''g'' THEN ''0''
		WHEN ''h'' THEN ''1''
		WHEN ''b'' THEN ''2''
		WHEN ''1'' THEN ''B''
		WHEN ''2'' THEN ''S''
		WHEN ''e'' THEN ''J''
		WHEN ''5'' THEN ''M''
		WHEN ''6'' THEN ''S''
		WHEN ''7'' THEN ''M''
		ELSE a.c_position_flag
	END C_POSITION_FLAG,
	'' '' C_STOCK_PROPERTY,
	d.c_stock_type C_STOCK_TYPE,
	d.C_STOP_FLAG C_STOP_FLAG,
	h.c_trustee C_TRUSTEE,
	'' '' C_ZRZT,
	(a.en_buy_balance - a.en_sale_balance) EN_ABSBUY_BALANCE,
	a.en_accumulate_profit EN_ACCUMULATE_PROFIT,
	nvl(tsfs.en_accumulate_profit, a.en_accumulate_profit * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_ACCUMULATE_PROFIT_BB,
	0 EN_ACC_PROFIT,
	0 EN_ACC_PROFIT_QJ,
	0 EN_ACC_PROFIT_WITH_FEE,
	0 EN_ACC_PROFIT_WITH_FEE1,
	abs(CASE WHEN d.c_stock_type in (''h'',''C'',''a'',''k'',''Z'') THEN 0 ELSE round(CASE WHEN d.C_MARKET_NO in (''n'',''o'') THEN sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ELSE 1 END 
	* sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'')/decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)),4) END) EN_AVG_JJ_PRICE,
	round(d.en_avg_price, 4) EN_AVG_PRICE,
	h.en_basic_rate * 100 EN_BASIC_RATE,
	decode(Nvl(a.l_begin_amount, 0), 0, 0, a.en_untransfered_invest / Nvl(a.l_begin_amount, 0)) EN_BEGIN_COST_PRICE,
	0 EN_BOND_CONVEXITY,
	(nvl(h.en_bond_interest *(1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))
      FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k, TBONDDETAILPROPERTYEX tbex
      WHERE k.l_date = d.l_date
        AND k.c_stock_type = d.c_stock_type
        AND k.c_tax_type = b.c_tax_type
        AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'')
        AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+)
        AND rownum = 1)), 0.00)) EN_BOND_INTEREST,
	0 EN_BOND_INTEREST_TAX,
	(CASE
		WHEN d.c_stock_type = ''5''
			AND nvl((SELECT a.vc_value FROM
     tsysparameter a WHERE a.l_serial_no = 60629), ''0'') = ''0'' THEN -999999999
			ELSE (nvl(decode(d.c_asset_class, ''3'', sf_get_bond_maturity(a.l_fund_id, d.c_market_no, a.vc_inter_code, d.en_last_price, a.l_date, h.c_pay_interest_type, h.c_interest_type, h.en_curr_face_price, h.en_pay_inteval, h.en_exist_limite, h.en_year_rate, h.l_begincal_date, h.l_end_date, h.c_net_price, h.en_bond_interest, ''1''), 0), 0))
		END) EN_BOND_MATURITY,
	(CASE
		WHEN d.c_stock_type = ''5''
			AND nvl((SELECT a.vc_value FROM
     tsysparameter a WHERE a.l_serial_no = 60629), ''0'') = ''0'' THEN -999999999
			ELSE (nvl(CASE WHEN (d.c_asset_class = ''3'' AND
     h.c_investor_operation_type <> ''0'' AND h.c_investor_operation_type IS NOT NULL) THEN sf_get_bond_maturity(a.l_fund_id,
     d.c_market_no, a.vc_inter_code, d.en_last_price, a.l_date, h.c_pay_interest_type, h.c_interest_type, h.en_curr_face_price,
     h.en_pay_inteval, h.en_exist_limite, h.en_year_rate, h.l_begincal_date, CASE WHEN (h.l_Investor_Operation_Date IS NULL OR
     h.l_Investor_Operation_Date = 0) THEN h.l_end_date ELSE h.l_Investor_Operation_Date END, h.c_net_price,
     h.en_bond_interest, ''1'') ELSE 0 END, 0))
		END) EN_BOND_MATURITY_XQ,
	0 EN_BOND_RATE,
	decode(d.c_asset_class, ''3'', round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, d.en_last_price, 0, ''1'', ''1''), 6)) EN_BOND_YIELD,
	(CASE
		WHEN (d.c_asset_class) = ''3''
			AND (h.c_investor_operation_type) <> ''0'' THEN
    round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, d.en_last_price, h.l_investor_operation_date, ''2'', ''1''), 6)
		END) EN_BOND_YIELD_XQ,
	nvl(case when d.c_market_no in (''o'', ''n'') then tsfs.EN_BUY_BALANCE else a.EN_BUY_BALANCE end ,0 ) EN_BUY_BALANCE,
	round((CASE WHEN d.c_asset_class = ''3'' THEN a.EN_BUY_BALANCE
     + nvl(h.en_bond_interest *(1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1
     ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type AND
     (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1))* a.L_BUY_AMOUNT, 0.00)
     ELSE a.EN_BUY_BALANCE END), 2) EN_BUY_BALANCE_QJ,
	decode(a.l_buy_amount, 0, 0, a.en_buy_balance /(a.l_buy_amount * decode(d.c_asset_class, ''a'',
     decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))) EN_BUY_PRICE,
	CASE
		WHEN d.c_asset_class = ''3'' THEN decode(a.l_buy_amount, 0, 0, a.en_buy_balance /
	   (a.l_buy_amount * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))
	   + nvl(h.en_bond_interest *(1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no
     DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type AND (k.c_market_no =
     d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1)), 0.00))
		ELSE decode(a.l_buy_amount, 0, 0, a.en_buy_balance /(a.l_buy_amount *
     decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1))))
	END EN_BUY_PRICE_QJ,
	nvl(case when d.c_market_no in (''o'', ''n'') then 0 else a.en_buy_unsettle_balance end,0) EN_BUY_UNSETTLE_BALANCE,
	CASE
		WHEN d.c_asset_class = ''9'' THEN decode(tf.en_pre_price, 0, 0,(d.EN_LAST_PRICE -
tf.en_pre_price) * 100 / tf.en_pre_price)
		ELSE decode(d.en_yesterday_close_price, 0, 0,(d.en_last_price -
d.en_yesterday_close_price)* 100 / d.en_yesterday_close_price)
	END EN_CALCULATE,
	(a.l_current_amount + a.l_prebuy_amount -a.l_presale_amount) EN_CHANGE_AMOUNT,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
     (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
				WHEN a.l_Current_Amount = 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END) /
     a.l_current_amount / decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))
		END
		ELSE
     CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE
     nvl(a.en_current_cost, 0) / abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1))
		END
	END EN_COST_PRICE,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class
      = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (nvl(tsfs.l_current_amount, a.l_current_amount) = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0)
     THEN 0
			ELSE (CASE
				WHEN nvl(tsfs.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsfs.en_untransfered_invest + tsfs.en_buy_balance +
               tsfs.EN_BUY_FEE),
               nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,
                nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance + tsfs.EN_BUY_FEE,(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,(
a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END) / nvl(tsfs.l_current_amount , a.l_current_amount ) /(decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)))
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)/ abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))
		END
	END EN_COST_PRICE_BB,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR (d.c_asset_class) = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (a.l_current_amount = 0)
			OR ((decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))) = 0) THEN 0
			ELSE (CASE
				WHEN a.l_Current_Amount = 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (a.en_turn_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          (a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END) /
     a.l_current_amount / (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)))
		END
		ELSE CASE
			WHEN ((a.l_current_amount) = 0)
			OR ((decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))) = 0) THEN 0
			ELSE
     (nvl(a.en_current_cost, 0)) / ((abs(a.l_current_amount)) *(decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))))
		END
	END EN_COST_PRICE_TURN,
	0 EN_COST_RATIO,
	sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) EN_CURRENCY_RATE,
	nvl(h.en_curr_face_price, 0) EN_CURR_FACE_PRICE,
	CASE
		WHEN a.l_current_amount + a.l_sale_amount <> 0 THEN a.en_dividend -
                     nvl(a.l_sale_amount, 0)* a.en_dividend /(a.l_current_amount + a.l_sale_amount)
		ELSE 0
	END EN_DIVIDEND,
	0 EN_ESG_GRADE,
	nvl(h.en_exist_limite, 0) EN_EXIST_LIMITE,
	a.l_current_amount * sf_get_impair_price(a.l_fund_id, a.vc_inter_code, a.l_date) EN_EXPECTED_IMPAIRMENT_LOSS,
	nvl(h.en_face_price, 0) EN_FACE_PRICE,
	0 EN_FACE_VALUE,
	h.en_fair_yield_ratio * 100 EN_FAIR_YIELD_RATIO,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
       (CASE
			WHEN a.l_Current_Amount = 0 THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
		ELSE CASE
			WHEN (a.l_current_amount = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END EN_FINANCE_INVEST,
	(CASE
		     WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND j.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE
		WHEN d.c_market_no = ''Y''
			AND
		     d.c_stock_type = ''R'' THEN 0
			ELSE CASE
				WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN
		     (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * (sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, 0, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2''))
				ELSE 0
			END
		END) EN_FINANCE_VALUE,
	0 EN_FLOAT_JJPROFIT_BB,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN
     0
		WHEN (a.l_current_amount = 0)
		OR (a.l_current_amount + a.l_sale_amount = 0) THEN 0
		ELSE ((CASE
			WHEN d.c_asset_class = ''b''
				AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
				WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
				WHEN d.c_market_no = ''Y''
					AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount)
					ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
				END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') +
     (CASE
			WHEN d.c_market_no = ''Y''
				AND d.c_stock_type = ''R'' THEN 0
				ELSE CASE
					WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, 0, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'')
					ELSE 0
				END
			END) ) -
	 CASE
			WHEN (d.c_asset_class <> ''9''
				AND NOT (d.c_asset_class = ''a''
					AND d.c_market_no = ''9''
					AND ''0'' = ''1'')) THEN (CASE
				WHEN a.l_Current_Amount = 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)
			ELSE nvl(a.en_current_cost, 0)
		END
	END * decode(a.C_POSITION_FLAG, ''2'', -1, ''b'', -1, 1) EN_FLOAT_PROFIT,
	0 EN_FLOAT_PROFIT_RATIO,
	0 EN_FLOAT_PROFIT_RATIO_BB,
	0 EN_FLOAT_PROFIT_RATIO_FQ,
	0 EN_FLOAT_PROFIT_RATIO_VALUE,
	0 EN_FLOAT_PROFIT_WITH_FEE,
	0 EN_FLOAT_QJPROFIT_BB,
	nvl(g.en_fund_value, 0) EN_FUND_VALUE,
	a.En_Interest_Gain EN_INTEREST_GAIN,
	a.en_interest_invest EN_INTEREST_INVEST,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR (d.c_asset_class) = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
      CASE
			WHEN ((a.l_current_amount + a.l_sale_amount) = 0) THEN 0
			ELSE
       ((a.en_interest_invest)+
       (a.L_BUY_AMOUNT) * (nvl(h.en_bond_interest *
                             (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))
                                     FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k, TBONDDETAILPROPERTYEX tbex
                                    WHERE k.l_date = d.l_date
                                      AND k.c_stock_type = d.c_stock_type
                                      AND k.c_tax_type = b.c_tax_type
                                      AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'')
                                      AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+)
                                      AND rownum = 1)),
0.00))) * (a.l_current_amount) /
       (a.l_current_amount + a.l_sale_amount)
		END
		ELSE 0
	END EN_INTEREST_INVESTN,
	nvl(a.en_interest_profit, 0) EN_INTEREST_PROFIT,
	CASE WHEN d.c_asset_class = ''9'' THEN 0 ELSE CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN (CASE
			WHEN a.l_Current_Amount = 0 THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
		ELSE CASE
			WHEN (a.l_current_amount = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END END EN_INVEST,
	CASE WHEN d.c_asset_class = ''9'' THEN 0 ELSE round(CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN (CASE
			WHEN a.l_Current_Amount = 0 THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
		ELSE CASE
			WHEN (a.l_current_amount = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no),4) END EN_INVEST_BB,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN
    0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN (CASE
			WHEN a.l_Current_Amount = 0 THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.En_Real_Cost + a.en_buy_balance + a.EN_real_BUY_FEE) -
           a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (a.En_Real_Cost - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_real_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE(a.En_Real_Cost + a.en_buy_balance + a.EN_real_BUY_FEE) - a.l_sale_amount * (CASE
				WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          (a.En_Real_Cost +
          a.en_buy_balance +
          a.EN_real_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
		ELSE CASE
			WHEN (a.l_current_amount = 0) THEN 0
			ELSE
    nvl(a.en_current_cost, 0)
		END
	END EN_INVEST_WITH_FEE,
	0 EN_ISSUE_RATIO,
	(CASE
		WHEN (d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'')
		OR (d.c_asset_class = ''c'') THEN
     sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'')
		ELSE decode(d.c_asset_class, ''3'', decode(h.c_net_price, 0, nvl(d.en_last_price, 0) - nvl(h.en_today_interest, 0),
     nvl(d.en_last_price, 0)), d.en_last_price)
	END) EN_JJ,
	0 EN_JJCB,
	decode(d.c_asset_class,''9'',0,CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN (CASE
			WHEN nvl(tsfs.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsfs.en_untransfered_invest + tsfs.en_buy_balance +
               tsfs.EN_BUY_FEE),
               nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
				WHEN (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,
                nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance + tsfs.EN_BUY_FEE,(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
				WHEN nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,(
a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
		ELSE CASE
			WHEN
     (a.l_current_amount = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END) EN_JJCB_BB,
	0 EN_JJFY,
	(CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND j.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''1'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE
		WHEN d.c_market_no = ''Y''
			AND
     d.c_stock_type = ''R'' THEN 0
			ELSE CASE
				WHEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))<> 0)
					AND d.c_asset_class <> ''3'' THEN
     (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * (sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, 0, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') )
					ELSE 0
				END
			END) EN_JJSZ,
	round(d.en_last_price, 4) EN_LAST_PRICE,
	0 EN_LOST_RATIO,
	0 EN_LOST_RATIO_OLD,
	0 EN_LOST_RATIO_TURN,
	0 EN_LT_VALUE,
	0 EN_MATURITY_ADJUST,
	0 EN_MATURITY_ADJUST_XQ,
	a.EN_NET_GAIN EN_NET_GAIN,
	h.EN_NEXT_BOND_INTEREST EN_NEXT_BOND_INTEREST,
	0 EN_OPEN_COST,
	nvl(h.en_pay_inteval, 0) EN_PAY_INTEVAL,
	(CASE
		WHEN d.c_asset_class = ''3'' THEN nvl(h.EN_VALUATE_POINT_VALUE, 0)
		WHEN d.c_stock_type = ''W'' THEN nvl((SELECT max(bd.EN_VALUATE_POINT_VALUE)
FROM TBONDPROPERTY bd WHERE bd.vc_inter_code = tf.vc_ctd_code), 0)
		ELSE 0
	END)* a.l_current_amount EN_POSITIONS_POINT_VALUE,
	0 EN_PREFER_PRICE,
	nvl(h.en_publish_price, 0) EN_PUBLISH_PRICE,
	sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''2'', ''6'', 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') EN_QJ,
	0 EN_QJCB,
	0 EN_QJCB_BB,
	0 EN_QJCB_PRICE,
	0 EN_QJFY,
	round((CASE
     WHEN d.c_asset_class = ''b'' AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
     WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
     WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount) ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''2'', ''6'', 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') +
	   (CASE WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN 0 ELSE CASE WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0
	   THEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, 0, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END END), 2) EN_QJSZ,
	0 EN_QJSZBJZ,
	0 EN_QJSZ_EXLXS,
	0 EN_QJ_EXLXS,
	a.en_real_buy_fee EN_REAL_BUY_FEE,
	nvl(tsfs.EN_real_BUY_FEE, a.EN_real_BUY_FEE * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_REAL_BUY_FEE_BB,
	Nvl(a.En_Real_Cost, 0) EN_REAL_COST,
	nvl(h.en_real_interest, 0) EN_REAL_INTEREST,
	a.en_real_sale_fee EN_REAL_SALE_FEE,
	nvl(tsfs.EN_real_SALE_FEE, a.EN_real_SALE_FEE * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_REAL_SALE_FEE_BB,
	0 EN_RETURN_RATE,
	0 EN_RETURN_RATE_NEW,
	nvl(case when d.c_market_no in (''o'', ''n'') then tsfs.EN_SALE_BALANCE else a.EN_SALE_BALANCE end ,0 ) EN_SALE_BALANCE,
	round((CASE WHEN d.c_asset_class = ''3'' THEN a.EN_SALE_BALANCE
     + nvl(h.en_bond_interest *(1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1
     ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type AND
     (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1))* a.L_SALE_AMOUNT, 0.00)
     ELSE a.EN_SALE_BALANCE END), 2) EN_SALE_BALANCE_QJ,
	decode(a.l_sale_amount, 0, 0, a.en_sale_balance /(a.l_sale_amount * decode(d.c_asset_class,
     ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))) EN_SALE_PRICE,
	CASE
		WHEN d.c_asset_class = ''3'' THEN decode(a.l_sale_amount, 0, 0, a.en_sale_balance /
     (a.l_sale_amount * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))
	   + nvl(h.en_bond_interest *(1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no
     DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type AND (k.c_market_no =
     d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1)), 0.00))
		ELSE decode(a.l_sale_amount, 0, 0, a.en_sale_balance /(a.l_sale_amount *
	   decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1))))
	END EN_SALE_PRICE_QJ,
	Nvl(a.EN_SALE_REAL_COST, 0) EN_SALE_REAL_COST,
	nvl(case when d.c_market_no in (''o'', ''n'') then 0 else a.en_sale_unsettle_balance end,0) EN_SALE_UNSETTLE_BALANCE,
	Nvl(abs(a.l_current_amount) * d.en_face_values, 0) EN_STOCK_VALUES,
	0 EN_STORE_RATIO,
	nvl(h.en_today_interest *(1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))
     FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex
      WHERE k.l_date = d.l_date
        AND k.c_stock_type = d.c_stock_type
        AND k.c_tax_type = b.c_tax_type
        AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'')
        AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+)
        AND rownum = 1)), 0.00) EN_TODAY_INTEREST,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1''))
	 THEN a.en_today_profit
		ELSE a.en_sale_balance - a.en_sale_fee - a.l_sale_amount * (CASE
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
          (CASE
				WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE(CASE
         WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
       END)
		END )
	END EN_TODAY_MOVE_PROFIT,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN a.en_today_profit
		ELSE nvl(tsfs.en_sale_balance, a.en_sale_balance * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) - nvl(tsfs.en_sale_fee, a.en_sale_fee * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no))
   - nvl(tsfs.l_sale_amount, a.l_sale_amount) * ( CASE
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
            (CASE
				WHEN (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,
                nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE
        (CASE
				WHEN nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          nvl(tsfs.en_untransfered_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,(a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
	END EN_TODAY_MOVE_PROFIT_BB,
	0 EN_TODAY_MOVE_PROFIT_H_FEE_QJ,
	0 EN_TODAY_MOVE_PROFIT_QJ,
	(CASE
		WHEN d.c_asset_class IN (''2'', ''4'') THEN round(sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) *((a.EN_SALE_BALANCE - a.L_SALE_AMOUNT * d.en_yesterday_close_price) + decode(a.L_BUY_AMOUNT, 0, 0,(a.L_BUY_AMOUNT * (d.en_last_price - a.EN_BUY_BALANCE / a.L_BUY_AMOUNT))) + ((a.l_current_amount - a.L_BUY_AMOUNT)*(d.en_last_price- d.en_yesterday_close_price ))), 2)
	END) EN_TODAY_MOVE_PROFIT_STOCK,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN a.en_today_profit
		ELSE a.en_sale_balance - a.en_sale_fee -
    a.l_sale_amount * (CASE
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
          (CASE
				WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (a.en_turn_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE(CASE
         WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          (a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
       END)
		END )
	END EN_TODAY_MOVE_PROFIT_TURN,
	0 EN_TODAY_MOVE_PROFIT_TURN_FEE,
	0 EN_TODAY_MOVE_PROFIT_WITH_FEE,
	0 EN_TODAY_PROFIT_BB,
	0 EN_TODAY_PROFIT_FEE_BB,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN a.en_today_profit
		ELSE nvl((tsfs.en_sale_balance - tsfs.en_sale_fee),(a.en_sale_balance - a.en_sale_fee)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no))
   - nvl(tsfs.l_sale_amount, a.l_sale_amount) * ( CASE
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
            (CASE
				WHEN (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (nvl(tsfs.en_turn_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,
                nvl(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE
        (CASE
				WHEN nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          nvl(tsfs.en_turn_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,(a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
	END EN_TODAY_PROFIT_TURN_BB,
	0 EN_TODAY_PROFIT_TURN_FEE_BB,
	0 EN_TODAY_PROFIT_WITH_FEE_BB,
	(a.en_real_buy_fee + a.en_real_sale_fee) EN_TOTAL_FEE,
	0 EN_TOTAL_PROFIT,
	0 EN_TOTAL_PROFIT_BB,
	0 EN_TOTAL_PROFIT_BB_WITH_FEE,
	0 EN_TOTAL_PROFIT_FEE_BB,
	0 EN_TOTAL_PROFIT_QJ,
	0 EN_TOTAL_PROFIT_QJ_WITH_FEE,
	0 EN_TOTAL_PROFIT_TURN_BB,
	0 EN_TOTAL_PROFIT_TURN_FEE_BB,
	0 EN_TOTAL_PROFIT_WITH_FEE,
	a.EN_TRADE_BALANCE EN_TRADE_BALANCE,
	a.EN_TRADING_FEE EN_TRADING_FEE,
	nvl(tsfs.EN_TRADING_FEE, a.EN_TRADING_FEE * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_TRADING_FEE_BB,
	a.en_turn_interest_invest EN_TURN_INTEREST_INVEST,
	nvl(a.en_turn_interest_profit, 0) EN_TURN_INTEREST_PROFIT,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR (d.c_asset_class) = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN decode(d.c_asset_class,
     ''a'', nvl(o.l_Multiplier_Unit, 0), nvl(tf.l_multiple, 1))= 0 THEN 0
			ELSE (CASE
				WHEN a.l_Current_Amount = 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (a.en_turn_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
					WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          (a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)
		END
		ELSE CASE
			WHEN ((a.l_current_amount) = 0) THEN 0
			ELSE
     (nvl(a.en_current_cost, 0))
		END
	END EN_TURN_INVEST,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
       (CASE
			WHEN nvl(tsfs.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsfs.en_turn_invest + tsfs.en_buy_balance +
               tsfs.EN_BUY_FEE),
               nvl(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
				WHEN (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
				ELSE
           (nvl(tsfs.en_turn_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,
                nvl(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE nvl(tsfs.en_turn_invest + tsfs.en_buy_balance + tsfs.EN_BUY_FEE,(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
				WHEN nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          nvl(tsfs.en_turn_invest + tsfs.en_buy_balance +
                tsfs.EN_BUY_FEE,(
a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsfs.l_Current_Amount + tsfs.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
		ELSE CASE
			WHEN (a.l_current_amount = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END EN_TURN_INVEST_BB,
	a.EN_TURN_INVEST EN_TURN_INVEST_QC,
	0 EN_TURN_PROFIT,
	nvl(tsfs.en_turn_profit, a.en_turn_profit * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_TURN_PROFIT_BB,
	a.en_turn_profit EN_TURN_PROFIT_QC,
	0 EN_TURN_PROFIT_WITH_FEE,
	0 EN_TURN_RATIO,
	a.EN_UNCARRYOVER_REAL_COST EN_UNCARRYOVER_REAL_COST,
	a.en_uncarryover_trading_fee EN_UNCARRYOVER_TRADING_FEE,
	a.en_untransfered_invest EN_UNTRANSFERED_INVEST,
	(decode(d.en_yesterday_close_price, 0, 0, (d.en_max_price - d.en_min_price) / d.en_yesterday_close_price * 100)) EN_UPDOWN_RATIO,
	nvl(h.EN_VALUATE_DURATION, 0) EN_VALUATE_DURATION,
	(CASE
		WHEN d.c_asset_class = ''3'' THEN nvl(h.EN_VALUATE_POINT_VALUE, 0)
		WHEN d.c_stock_type = ''W'' THEN nvl((SELECT max(bd.EN_VALUATE_POINT_VALUE)
FROM TBONDPROPERTY bd WHERE bd.vc_inter_code = tf.vc_ctd_code), 0)
		ELSE 0
	END) EN_VALUATE_POINT_VALUE,
	0 EN_VALUATE_SPREAD_DURATION,
	0 EN_VALUATION_FULL,
	0 EN_VALUATION_PROFIT,
	(CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND j.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE
		WHEN d.c_market_no = ''Y''
			AND
     d.c_stock_type = ''R'' THEN 0
			ELSE CASE
				WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN
     (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * (sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, 0, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2''))
				ELSE 0
			END
		END) EN_VALUE,
	CASE WHEN d.c_stock_type in (''h'',''C'',''a'',''k'',''Z'') THEN 0 ELSE ROUND(((CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND j.c_stock_type = ''R'' THEN
     abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * (CASE WHEN d.c_asset_class = ''9'' AND a.c_position_flag = ''2'' THEN -1 ELSE 1 END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, 0, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') +
     (CASE
		WHEN d.c_market_no = ''Y''
			AND d.c_stock_type = ''R'' THEN 0
			ELSE CASE
				WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0
     THEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, 0, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'')
				ELSE 0
			END
		END))* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO,
     b.vc_currency_no, b.l_fund_id, b.l_set_no),2) END EN_VALUE_CURRENCY,
	0 EN_VALUE_RATIO,
	nvl(h.en_year_rate * 100, 0) EN_YEAR_RATE,
	d.en_yesterday_close_price EN_YESTERDAY_CLOSE_PRICE,
	a.en_value_yesterday EN_YESTERDAY_VALUE,
	a.en_accumulate_profit EN_YESTODAY_TOTAL_PROFIT,
	0 EN_ZONGTI_PROFIT_BB,
	nvl(d.EN_ZZD_PRICE, 0) EN_ZZD_PRICE,
	CASE
		WHEN d.c_asset_class <> ''3'' THEN -power(10, 21)
		ELSE round(a.l_current_amount * nvl(d.EN_ZZD_PRICE, 0), 2)
	END EN_ZZD_VALUE,
	decode(CASE WHEN (d.c_stock_type IN (''8'', ''9'') OR d.c_asset_class = ''5'') THEN 0 WHEN
     (d.c_asset_class <> ''9'' AND NOT (d.c_asset_class = ''a'' AND d.c_market_no = ''9'' AND ''0'' = ''1'')) THEN CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE (CASE WHEN a.l_Current_Amount = 0 THEN 0 WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
          WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
         WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
       END) END) /
     a.l_current_amount / decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) END ELSE
     CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE
     nvl(a.en_current_cost, 0) / abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) END END, 0, 0, CASE WHEN d.c_asset_class <> ''3'' THEN -power(10, 21) ELSE (round(nvl(d.EN_ZZD_PRICE, 0)/(CASE WHEN (d.c_stock_type IN (''8'', ''9'') OR d.c_asset_class = ''5'') THEN 0 WHEN
     (d.c_asset_class <> ''9'' AND NOT (d.c_asset_class = ''a'' AND d.c_market_no = ''9'' AND ''0'' = ''1'')) THEN CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE (CASE WHEN a.l_Current_Amount = 0 THEN 0 WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
          WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
         WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
       END) END) /
     a.l_current_amount / decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) END ELSE
     CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE
     nvl(a.en_current_cost, 0) / abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) END END)-1 , 4 ) * 100 ) END ) EN_ZZD_VALUE_DEVIATION,
	nvl(d.EN_ZZ_PRICE, 0) EN_ZZ_PRICE,
	CASE
		WHEN d.c_asset_class <> ''3'' THEN -power(10, 21)
		ELSE round(a.l_current_amount * nvl(d.EN_ZZ_PRICE, 0), 2)
	END EN_ZZ_VALUE,
	decode(CASE WHEN (d.c_stock_type IN (''8'', ''9'') OR d.c_asset_class = ''5'') THEN 0 WHEN
     (d.c_asset_class <> ''9'' AND NOT (d.c_asset_class = ''a'' AND d.c_market_no = ''9'' AND ''0'' = ''1'')) THEN CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE (CASE WHEN a.l_Current_Amount = 0 THEN 0 WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
          WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
         WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
       END) END) / a.l_current_amount /
   decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) END ELSE
     CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE
     nvl(a.en_current_cost, 0) / abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) END END, 0, 0, CASE WHEN d.c_asset_class <> ''3'' THEN -power(10, 21) ELSE (round(nvl(d.EN_ZZ_PRICE, 0)/(CASE WHEN (d.c_stock_type IN (''8'', ''9'') OR d.c_asset_class = ''5'') THEN 0 WHEN
     (d.c_asset_class <> ''9'' AND NOT (d.c_asset_class = ''a'' AND d.c_market_no = ''9'' AND ''0'' = ''1'')) THEN CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE (CASE WHEN a.l_Current_Amount = 0 THEN 0 WHEN d.c_asset_class IN (''2'', ''4'') THEN
           (a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) -
           a.l_sale_amount * (CASE
          WHEN (a.l_Current_Amount + a.l_sale_amount -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
          ELSE
           (a.en_untransfered_invest - nvl(a.en_res_untransfered_invest, 0) +
           a.en_buy_balance + a.EN_BUY_FEE) /
           (a.l_Current_Amount + a.l_sale_amount -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
        END) ELSE(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE) - a.l_sale_amount * (CASE
         WHEN (a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
         ELSE
          (a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) /
          (a.l_Current_Amount +
          a.l_sale_amount)
       END) END) / a.l_current_amount /
   decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) END ELSE
     CASE WHEN (a.l_current_amount = 0) OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0 ELSE
     nvl(a.en_current_cost, 0) / abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) END END)-1 , 4) * 100 ) END) EN_ZZ_VALUE_DEVIATION,
	(a.l_buy_amount - a.l_sale_amount) L_ABSBUY_AMOUNT,
	a.l_current_amount L_AMOUNT,
	to_char(nvl(h.l_begincal_date, 0)) L_BEGINCAL_DATE,
	Nvl(a.l_begin_amount, 0) L_BEGIN_AMOUNT,
	a.l_buy_amount L_BUY_AMOUNT,
	a.l_buy_unsettle_amount L_BUY_UNSETTLE_AMOUNT,
	d.L_CUSTOMIZE_ISSUER_ID L_CUSTOMIZE_ISSUER_ID,
	to_char(a.l_date) L_DATE,
	to_char(nvl(h.l_end_date, 0)) L_END_DATE,
	a.l_fund_id L_FUND_ID,
	h.l_Investor_Operation_Date L_INVESTOR_OPERATION_DATE,
	decode(sign(h.l_end_date - h.l_date),-1, 0, sf_date_diff(h.l_date, h.l_end_date)) L_LEFT_DAYS,
	sf_get_bond_remainday(h.l_end_date, h.L_INVESTOR_OPERATION_DATE, h.L_PUBLISHER_OPERATION_DATE,
     h.C_INTEREST_TYPE, h.L_BEGINCAL_DATE, h.EN_PAY_INTEVAL,
	 greatest(to_date(to_char(h.l_date), ''yyyyMMdd''), to_date(to_char(h.l_begincal_date), ''yyyyMMdd'')), 1, 0, h.C_INVESTOR_OPERATION_TYPE,
     h.C_PUBLISHER_OPERATION_TYPE, h.L_NEXT_RATECHANGE_DATE, h.L_NEXTPAYMENT_DATE) L_LEFT_TERM,
	(CASE
		WHEN h.c_interest_type = ''1'' THEN decode(sign(h.l_end_date - h.l_date),-1, 0, sf_date_diff(h.l_date, h.l_end_date))
		ELSE decode(Sign(h.l_End_Date -Sf_Next_Interest_Date(h.l_Begincal_Date, h.En_Pay_Inteval)), -1, Sf_Date_Diff(h.l_Date, h.l_End_Date), decode(sign(sf_next_interest_date(h.l_begincal_date, h.en_pay_inteval) - h.l_date),-1, 0, sf_date_diff(h.l_date, sf_next_interest_date(h.l_begincal_date, h.en_pay_inteval))))
	END)/ 365 L_LEFT_TERM_YEAR,
	'' '' L_LISTING_DATE,
	to_char(nvl(h.l_market_date, decode(d.c_asset_class, ''2'', d.L_LISTING_DATE, 0))) L_MARKET_DATE,
	d.vc_mother_company_ids L_MOTHER_COMPANY_ID,
	decode(d.c_asset_class, ''a'', nvl(o.l_Multiplier_Unit, 0), nvl(tf.l_multiple, 1)) L_MULTIPLE,
	to_char(sf_next_interest_date(h.l_begincal_date, h.en_pay_inteval)) L_NEXT_INTEREST_DATE,
	(CASE
		WHEN h.c_pay_capital_type = ''2'' THEN (
		SELECT
			min(t.l_pay_date) l_pay_date
		FROM
			tbondpayratio t
		WHERE
			t.l_pay_date >= a.l_date
			AND t.vc_inter_code = a.vc_inter_code)
		ELSE 0
	END) L_PAY_DATE,
	a.l_prebuy_amount L_PREBUY_AMOUNT,
	a.l_presale_amount L_PRESALE_AMOUNT,
	to_char(nvl(h.l_publish_date, 0)) L_PUBLISH_DATE,
	0 L_REDEEM_DAYS,
	a.L_RESTRICTED_AMOUNT L_RESTRICTED_AMOUNT,
	a.l_sale_amount L_SALE_AMOUNT,
	a.l_sale_unsettle_amount L_SALE_UNSETTLE_AMOUNT,
	0 L_TBDC_BOND_AMOUNT,
	nvl(d.l_total_amount, 0) L_TOTAL_AMOUNT,
	nvl(d.l_turnover_amount, 0) L_TURNOVER_AMOUNT,
	h.l_zqhs_begindate L_ZQHS_BEGINDATE,
	h.l_zqhs_enddate L_ZQHS_ENDDATE,
	0 L_ZSSSL,
	a.vc_bind_seat VC_BIND_SEAT,
	d.vc_bloomberg_code VC_BLOOMBERG_CODE,
	''所有组合'' VC_COMBI_NAME,
	''-1'' VC_COMBI_NO,
	(
	SELECT
		a.vc_currency_name
	FROM
		tcurrencyinfo a
	WHERE
		a.vc_currency_no = d.VC_TRADE_CURRENCY_NO) VC_CURRENCY_NAME,
	b.vc_currency_no VC_CURRENCY_NO_BB,
	d.vc_cusip_code VC_CUSIP_CODE,
	tc.vc_custom_class VC_CUSTOM_CLASS,
	z.vc_full_name VC_FULL_NAME,
	b.vc_fund_caption VC_FUND_CAPTION,
	b.vc_fund_code VC_FUND_CODE,
	'' '' VC_FUND_MANAGERS,
	b.vc_fund_name VC_FUND_NAME,
	'' '' VC_GROUPTYPE_NAME,
	'' '' VC_GROUP_NAME,
	d.vc_international_code VC_INTERNATIONAL_CODE,
	a.vc_inter_code VC_INTER_CODE,
	z.VC_ISSUER_INDUSTRY VC_ISSUER_INDUSTRY,
	z.vc_issuer_name VC_ISSUER_NAME,
	'' '' VC_LAYERING,
	e.vc_market_name VC_MARKET_NAME,
	d.vc_mixed_type VC_MIXED_TYPE,
	td1.vc_item_name VC_OTHER_APPRAISE_ONE,
	td2.vc_item_name VC_OTHER_APPRAISE_TWO,
	(
	SELECT
		(CASE
			WHEN count(DISTINCT tm.vc_group_name) <= 1 THEN max(tm.vc_group_name)
			ELSE ''混合''
		END)
	FROM
		taccountgroup tm,
		tgroupfundcombi tg
	WHERE
		tm.l_group_id = tg.l_group_id
		AND tg.l_fund_id = a.l_fund_id
		AND tm.c_group_type = ''2'') VC_QRY_GROUP_NAME,
	b.vc_remarks VC_REMARKS,
	d.vc_report_code VC_REPORT_CODE,
	d.vc_ric_code VC_RIC_CODE,
	'' '' VC_SALE_CHANNEL,
	d.vc_sedol_code VC_SEDOL_CODE,
	a.vc_stockholder_id VC_STOCKHOLDER_ID,
	j.vc_stocktype_name VC_STOCKTYPE_NAME,
	d.vc_stock_name VC_STOCK_NAME
FROM
	TFUNDSTOCK a,
	tstockinfo d ,
	TSETTLEFUNDSTOCK tsfs,
	TFUTURESINFO tf,
	TISSUER z1,
	TBONDPROPERTY h,
	toptionproperty o,
	vfundasset g,
	TFUNDINFO b,
	TMARKETINFO e,
	TSTOCKTYPE j,
	tdictionary td1,
	tdictionary td2,
	(
	SELECT
		tc.vc_inter_code,
		tc.vc_custom_class
	FROM
		TCUSTOMCLASS tc
	WHERE
		tc.l_org_id = 0) tc,
	(
	SELECT
		tg.l_fund_id ,
		substr(sf_o3_concat(tg.vc_group_name), 0, 2000) vc_group_name
	FROM
		(
		SELECT
			DISTINCT *
		FROM
			(
			SELECT
				tg.l_fund_id,
				tm.vc_group_name,
				RANK() OVER(PARTITION BY tg.l_fund_id ORDER BY tm.l_group_id DESC) mm
			FROM
				taccountgroup tm,
				tgroupfundcombi tg
			WHERE
				tm.l_group_id = tg.l_group_id
				AND tm.c_group_type = ''2'')
		WHERE
			mm <= 20) tg
	GROUP BY
		tg.l_fund_id ) tm,
	TISSUER z
WHERE
	a.vc_inter_code = d.vc_inter_code
	AND a.l_date = d.l_date
	AND a.L_FUND_ID = tsfs.L_FUND_ID(+)
	AND a.VC_BIND_SEAT = tsfs.VC_BIND_SEAT(+)
	AND a.VC_STOCKHOLDER_ID = tsfs.VC_STOCKHOLDER_ID(+)
	AND a.C_INVEST_TYPE = tsfs.C_INVEST_TYPE(+)
	AND a.VC_INTER_CODE = tsfs.VC_INTER_CODE(+)
	AND a.C_POSITION_FLAG = tsfs.C_POSITION_FLAG(+)
	AND a.vc_inter_code = tf.vc_inter_code(+)
	AND (CASE
		WHEN instr(d.VC_MOTHER_COMPANY_IDS, '','') > 1 THEN substr(d.VC_MOTHER_COMPANY_IDS, 0, instr(d.VC_MOTHER_COMPANY_IDS, '','') - 1)
		ELSE d.VC_MOTHER_COMPANY_IDS
	END) = z1.l_issuer_id(+)
	AND d.l_date = z1.l_date(+)
	AND a.vc_inter_code = h.vc_inter_code(+)
	AND a.vc_inter_code = o.vc_inter_code(+)
	AND a.l_fund_id = g.l_fund_id(+)
	AND a.l_fund_id = b.l_fund_id
	AND d.c_market_no = e.c_market_no
	AND d.c_stock_type = j.c_stock_type
	AND d.c_market_no = j.c_market_no
	AND td1.l_dictionary_no(+) = 60096
	AND h.c_other_appraise_one = td1.c_lemma_item(+)
	AND td2.l_dictionary_no(+) = 60097
	AND h.c_other_appraise_two = td2.c_lemma_item(+)
	AND a.vc_inter_code = tc.vc_inter_code(+)
	AND a.l_fund_id = tm.l_fund_id(+)
	AND d.l_company_id = z.l_issuer_id(+)
	AND d.l_date = z.l_date(+)
	AND b.c_fund_status NOT IN (''4'', ''5'', ''6'')
	AND ((a.l_buy_amount + a.l_sale_amount) <> 0
		OR a.l_current_amount <> 0)
	AND d.c_asset_class IN (''1'', ''2'', ''3'', ''4'', ''5'', ''6'', ''7'', ''8'', ''9'', ''D'', ''a'')
	and a.vc_inter_code not like ''%RQ'' and a.vc_inter_code not like ''%RZ'' and d.vc_report_code <> ''888880''
	and d.c_stock_type <> ''8''
	AND a.C_POSITION_FLAG NOT IN (''m'', ''c'', ''d'', ''i'', ''j'')
	AND rownum <= 50000) where (:L_FUND_ID IS NULL OR LENGTH(:L_FUND_ID) = 0 OR INSTR('','' || :L_FUND_ID || '','', '','' || TO_CHAR(L_FUND_ID) || '','') > 0)'),
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

-- 初始化入参配置：当前库查询不传业务日期，仅按产品编号做外层过滤。
DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-fundstkbal');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-fundstkbal', 1, '产品编号', 'Y', 'productId', NULL, 'L_FUND_ID');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-fundstkbal', 2, '开始结束日期（,分割）', 'Y', 'BEGIN_END_DATE', NULL, 'L_DATE');

-- 初始化出参配置：按 docs/基金证券_指定字段中英文对应.csv 配置“基金证券”指定字段；主键按 TFUNDSTOCK 实际主键字段标记。
DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-fundstkbal');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 1, '金融工具分类', 'Y', 'FNC_TOOL_CLASS', 'C_INVEST_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 2, '交易持仓方向', 'Y', 'TRD_POSITION_DIRECT', 'C_POSITION_FLAG', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 3, '实现盈亏', 'N', 'REALIZE_PROFIT', 'EN_ACCUMULATE_PROFIT_BB', '2', NULL, 'EN_ACCUMULATE_PROFIT_BB+EN_TODAY_MOVE_PROFIT_BB');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 4, '估值计算价', 'N', 'VALU_CALC_PRICE', 'EN_AVG_JJ_PRICE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 5, '当日买入金额', 'N', 'TD_BUYAMT', 'EN_BUY_BALANCE', '2', NULL, 'EN_BUY_BALANCE');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 6, '买入成本', 'N', 'BUY_COST', 'EN_JJCB_BB', '2', 'BUY_COST', 'EN_JJCB_BB');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 7, '当日卖出金额', 'N', 'TD_SELLAMT', 'EN_SALE_BALANCE', '2', NULL, 'EN_SALE_BALANCE');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 9, '总市值', 'N', 'TOTAL_MKT_VAL', 'EN_VALUE_CURRENCY', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 10, '持仓数量', 'N', 'POSITION_QTY', 'L_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 11, '期初持仓数量', 'N', 'BEGIN_POSITION', 'L_BEGIN_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 12, '当日买量', 'N', 'TD_BUY_QTY', 'L_BUY_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 13, '业务日期', 'N', 'BUSIDATE', 'L_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 14, '产品编号', 'Y', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 15, '当日卖量', 'N', 'TD_SELL_QTY', 'L_SALE_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 16, '席位号', 'Y', 'SEAT_NO', 'VC_BIND_SEAT', NULL, 'MKT_CODE=="003"?"SEAT5":(MKT_CODE=="004"?"SEAT6":(MKT_CODE=="007"?"SEAT7":SEAT_NO))', NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 17, '证券代码', 'Y', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 18, '市场代码', 'Y', 'MKT_CODE', 'C_MARKET_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-fundstkbal', 19, '股东代码', 'Y', 'SECUID', 'VC_STOCKHOLDER_ID', NULL, 'MKT_CODE=="003"?"HOLDER5":(MKT_CODE=="004" ? "HOLDER6" : SUB_BEFORE(SECUID,"_"))', NULL);

COMMIT;

-- total: 1023
-- C_INVEST_TYPE_NO：1(365),3(653),a(5)
-- C_POSITION_DIRECTION: 1(996),2(5),g(11),h(11)
-- L_FUND_ID: (31)
-- VC_BIND_SEAT: (9)
-- VC_REPORT_CODE：（981）
-- VC_STOCKHOLDER_ID: (43)

-- total: 1021
-- FNC_TOOL_CLASS 金融工具分类:交易性金融资产(368),可供出售金融资产(653)
-- TRD_POSITION_DIRECT 交易持仓方向: 多头（994）,空头（5）,权利方（11）,义务方（11）
-- PRODUCT_ID 产品编号：（36）
-- SEAT_NO 席位号：（9）
-- SCR_CODE 证券代码：（982）
-- SECUID 股东代码：（46）
