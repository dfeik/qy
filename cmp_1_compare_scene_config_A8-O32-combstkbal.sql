-- ICC 数据迁移核对工具：O32/A8 场景配置脚本 (MySQL 兼容版)
-- 说明：本脚本仅初始化 O32 产品资产查询场景配置。
-- 修改说明：
--   1. 移除 Oracle 专有函数 TO_CLOB()，MySQL 中直接使用字符串字面量
--   2. 将 Oracle q'[...]' 引用语法转换为 MySQL 标准单引号字符串（内部单引号转义为 ''）
--   3. 将 Oracle 字符串连接操作符 || 替换为 MySQL CONCAT() 函数
--   注意：TARGET_RESULT_SOURCE 中嵌入的 SQL 仍为 Oracle 语法（运行于 O32 Oracle 数据库），仅外层 DML 改为 MySQL 兼容


DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-combstkbal');

INSERT INTO ICC_COMPARE_SCENE_CONFIG
(SCENE_CODE, SCENE_NAME, SOURCE_SYSTEM, SOURCE_TYPE, SOURCE_DATASOURCE, SOURCE_RESULT_SOURCE, SOURCE_INPUT_PARAM_PROCESSOR, SOURCE_OUTPUT_RESULT_PROCESSOR, TARGET_SYSTEM, TARGET_TYPE, TARGET_DATASOURCE, TARGET_RESULT_SOURCE, TARGET_INPUT_PARAM_PROCESSOR, TARGET_OUTPUT_RESULT_PROCESSOR, ENABLED_FLAG)
VALUES('A8-O32-combstkbal', '组合持仓查询', 'A8', 'BEX', NULL, '/api/queryCombStkBalA6', 'DefaultInputProcessor', 'DefaultOutputProcessor', 'O32', 'DB', 'O32', 'select * from (SELECT
	/*+ #HINT#63# */
	z.C_APPRAISE C_APPRAISE,
	d.c_asset_class C_ASSET_CLASS,
	'' '' C_ATTORN_TYPE,
	h.c_basic_rate_type C_BASIC_RATE_TYPE,
	tb.c_bonus_type C_BONUS_TYPE,
	(CASE
		WHEN (nvl(f.l_yjuncirculated_amount, 0) + nvl(f.l_uncirculated_amount, 0)) < a.l_current_amount
		AND (nvl(f.l_yjuncirculated_amount, 0) + nvl(f.l_uncirculated_amount, 0)) > 0 THEN ''1''
		WHEN nvl(f.l_yjuncirculated_amount, 0) > 0
		OR nvl(f.l_uncirculated_amount, 0) > 0
		OR (nvl(f.l_today_dividend_right_amount, 0) + nvl(f.l_dividend_right_amount, 0)) > 0
		OR nvl(f.l_total_shareout, 0) > 0 THEN ''2''
		WHEN a.l_sale_amount > 0 THEN ''3''
		WHEN a.l_buy_amount > 0 THEN ''4''
		WHEN a.l_restricted_amount > 0 THEN ''5''
	END) C_COLOR_FLAG,
	(CASE
		WHEN a.C_MARKET_NO NOT IN (''n'', ''o'') THEN ''N/A''
		WHEN
      a.C_MARKET_NO IN (''n'', ''o'')
		AND d.C_BS_FLAG = ''1'' THEN ''是''
		ELSE ''否''
	END) C_HKBD_FLAG,
	h.c_inside_appraise C_INSIDE_APPRAISE,
	h.c_investor_operation_type C_INVESTOR_OPERATION_TYPE,
	z.c_inside_appraise C_ISSUER_INSIDE_APPRAISE,
	z.C_ISSUER_OTHER_APPRAISE_ONE C_ISSUER_OTHER_APPRAISE_ONE,
	z.c_outer_appraise C_ISSUER_OUTER_APPRAISE,
	'' '' C_IS_NXT,
	'' '' C_LEVEL_EXPECTATION,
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
	'' '' C_PASS_SPPI_TEST,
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
	CASE
		a.c_invest_type WHEN ''b'' THEN ''1''
		WHEN ''c'' THEN ''2''
		ELSE ''0''
	END TRD_POSITION_TYPE,
	(CASE
		WHEN a.C_MARKET_NO = ''1'' THEN ''001''
		WHEN a.C_MARKET_NO = ''2'' THEN ''002''
		WHEN a.C_MARKET_NO = ''3'' THEN ''011''
		WHEN a.C_MARKET_NO = ''4'' THEN ''009''
		WHEN a.C_MARKET_NO = ''5'' THEN ''003''
		WHEN a.C_MARKET_NO = ''6'' THEN ''004''
		WHEN a.C_MARKET_NO = ''7'' THEN ''007''
		WHEN a.C_MARKET_NO = ''9'' THEN ''010''
		WHEN a.C_MARKET_NO = ''j'' THEN ''006''
		WHEN a.C_MARKET_NO = ''k'' THEN ''012''
		WHEN a.C_MARKET_NO = ''n'' THEN ''015''
		WHEN a.C_MARKET_NO = ''o'' THEN ''016''
		WHEN a.C_MARKET_NO = ''r'' THEN ''018''
		ELSE ''001''
	END) C_MARKET_NO,
	CASE
		WHEN a.c_invest_type NOT IN (''1'', ''2'', ''3'') THEN ''01''
		ELSE ''0'' || a.c_invest_type
	END C_INVEST_TYPE,
	'' '' C_STOCK_PROPERTY,
	d.C_STOCK_TYPE C_STOCK_TYPE,
	d.C_STOP_FLAG C_STOP_FLAG,
	h.c_trustee C_TRUSTEE,
	'' '' C_ZRZT,
	a.en_buy_balance - a.en_sale_balance EN_ABSBUY_BALANCE,
	a.en_accumulate_profit EN_ACCUMULATE_PROFIT,
	round(nvl(tsus.en_accumulate_profit, a.en_accumulate_profit * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)),2) EN_ACCUMULATE_PROFIT_BB,
	0 EN_ACC_PROFIT,
	0 EN_ACC_PROFIT_QJ,
	0 EN_ACC_PROFIT_WITH_FEE,
	0 EN_ACC_PROFIT_WITH_FEE1,
	nvl(k.en_asset_value, 0) EN_ASSET_VALUE,
	0 EN_ASSET_VALUE_RATIO,
	abs(CASE WHEN d.c_stock_type in (''h'',''C'',''a'',''k'',''Z'') THEN 0 ELSE round(CASE WHEN a.C_MARKET_NO in (''n'',''o'') THEN sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ELSE 1 END 
	* sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'')/decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)),4) END) EN_AVG_JJ_PRICE,
	round(d.en_avg_price, 4) EN_AVG_PRICE,
	h.en_basic_rate * 100 EN_BASIC_RATE,
	decode(Nvl(a.l_begin_amount, 0) + Nvl(f.l_Today_Dividend_Right_Amount, 0), 0,
        0, a.en_untransfered_invest / (Nvl(a.l_begin_amount, 0) + Nvl(f.l_Today_Dividend_Right_Amount, 0))) EN_BEGIN_COST_PRICE,
	nvl(decode(d.c_asset_class, ''3'', sf_get_bond_convexity(a.vc_inter_code,
         d.en_last_price, sf_get_bond_yield(a.l_date, a.vc_inter_code, d.en_last_price, 0, ''1'', ''1''), a.l_date,
           h.c_pay_interest_type, h.c_interest_type, h.en_curr_face_price, h.en_pay_inteval,
           h.en_exist_limite, h.en_year_rate, h.l_begincal_date, h.l_end_date, h.c_net_price,
        h.en_bond_interest), 0), 0) EN_BOND_CONVEXITY,
	nvl(h.en_bond_interest * (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))
      FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex
      WHERE k.l_date = d.l_date
        AND k.c_stock_type = d.c_stock_type
        AND k.c_tax_type = b.c_tax_type
        AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'')
        AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+)
        AND rownum = 1)), 0.00) EN_BOND_INTEREST,
	0 EN_BOND_INTEREST_TAX,
	(CASE
		WHEN d.c_stock_type = ''5''
			AND nvl((SELECT a.vc_value FROM
     tsysparameter a WHERE a.l_serial_no = 60629), ''0'') = ''0'' THEN -999999999
			ELSE nvl(decode(d.c_asset_class, ''3'',
     sf_get_bond_maturity(a.l_fund_id, d.c_market_no, a.vc_inter_code, d.en_last_price,
     a.l_date, h.c_pay_interest_type, h.c_interest_type, h.en_curr_face_price, h.en_pay_inteval,
     h.en_exist_limite, h.en_year_rate, h.l_begincal_date, h.l_end_date, h.c_net_price, h.en_bond_interest, ''1''),
     0), 0)
		END) EN_BOND_MATURITY,
	(CASE
		WHEN d.c_stock_type = ''5''
			AND nvl((SELECT a.vc_value FROM
     tsysparameter a WHERE a.l_serial_no = 60629), ''0'') = ''0'' THEN -999999999
			ELSE nvl(CASE
     WHEN (d.c_asset_class = ''3'' AND h.c_investor_operation_type <> ''0'' AND h.c_investor_operation_type IS NOT NULL) THEN
     sf_get_bond_maturity(a.l_fund_id, d.c_market_no, a.vc_inter_code, d.en_last_price, a.l_date,
     h.c_pay_interest_type, h.c_interest_type, h.en_curr_face_price, h.en_pay_inteval, h.en_exist_limite,
     h.en_year_rate, h.l_begincal_date, CASE WHEN (h.l_Investor_Operation_Date IS NULL OR
     h.l_Investor_Operation_Date = 0) THEN h.l_end_date ELSE h.l_Investor_Operation_Date END, h.c_net_price, h.en_bond_interest, ''1'') ELSE 0 END, 0)
		END) EN_BOND_MATURITY_XQ,
	round(nvl(h.en_today_interest *
     (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))
             FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex
            WHERE k.l_date = d.l_date
              AND k.c_stock_type = d.c_stock_type
              AND k.c_tax_type = b.c_tax_type
              AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'')
              AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+)
              AND rownum = 1)),
     0.00) * a.l_current_amount, 2) EN_BOND_RATE,
	decode(d.c_asset_class, ''3'', round(100 *
              sf_get_bond_yield(a.l_date, a.vc_inter_code, d.en_last_price, 0, ''1'', ''1''), 6)) EN_BOND_YIELD,
	Decode(d.c_Asset_Class, ''3'', Round(100 *
         Sf_Get_Bond_Yield(a.l_Date, a.Vc_Inter_Code, Decode((a.l_Current_Amount + a.l_Sale_Amount),
      0, 0,(a.En_Untransfered_Invest + a.En_Buy_Balance + a.En_Buy_Fee) /(a.l_Current_Amount + a.l_Sale_Amount)), 0, ''1'', ''1''),
         3)) EN_BOND_YIELD_CBJ,
	(CASE
		WHEN d.c_asset_class = ''3''
			AND h.c_investor_operation_type <> ''0'' THEN
    round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, d.en_last_price, h.l_investor_operation_date, ''2'', ''1''), 6)
		END) EN_BOND_YIELD_XQ,
	nvl(case when a.c_market_no  in (''o'', ''n'') then tsus.EN_BUY_BALANCE else a.EN_BUY_BALANCE end ,0 ) EN_BUY_BALANCE,
	round((CASE WHEN d.c_asset_class = ''3'' THEN a.EN_BUY_BALANCE + nvl(h.en_bond_interest * (1 -
     (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date =
     d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type AND (k.c_market_no = d.c_market_no OR
     k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1))* a.L_BUY_AMOUNT, 0.00 ) ELSE a.EN_BUY_BALANCE END), 2) EN_BUY_BALANCE_QJ,
	decode(a.l_buy_amount, 0, 0, a.en_buy_balance / (a.l_buy_amount *
       decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))) EN_BUY_PRICE,
	CASE
		WHEN d.c_asset_class = ''3'' THEN decode(a.l_buy_amount, 0, 0, a.en_buy_balance /
     (a.l_buy_amount * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))+
		 nvl(h.en_bond_interest * (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY
     k1.c_market_no DESC) k, TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type
     AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1)), 0.00))
		ELSE decode(a.l_buy_amount, 0, 0,
     a.en_buy_balance / (a.l_buy_amount * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)),
     nvl(tf.l_multiple, 1))))
	END EN_BUY_PRICE_QJ,
	decode(nvl(g.en_fund_value, 0), 0, 0,
      a.en_buy_balance * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id,
b.l_set_no) / g.en_fund_value * 100) EN_BUY_RATIO,
	nvl(case when a.c_market_no in (''o'', ''n'') then 0 else a.en_buy_unsettle_balance end,0) EN_BUY_UNSETTLE_BALANCE,
	CASE
		WHEN d.c_asset_class = ''9'' THEN decode(tf.en_pre_price, 0, 0,(d.EN_LAST_PRICE -
tf.en_pre_price) * 100 / tf.en_pre_price)
		ELSE decode(d.en_yesterday_close_price, 0, 0,(d.en_last_price -
d.en_yesterday_close_price)* 100 / d.en_yesterday_close_price)
	END EN_CALCULATE,
	a.l_current_amount + a.l_prebuy_amount - a.l_presale_amount EN_CHANGE_AMOUNT,
	0 EN_CONCENTRATION_RATIO,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class
     = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (a.l_current_amount + a.l_sale_amount = 0)
			OR
     (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0)
			OR (a.l_Current_Amount = 0) THEN 0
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
			END)/
      a.l_Current_Amount /(decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)))
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)/ abs(a.l_current_amount)/ decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))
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
			WHEN
   (nvl(tsus.l_current_amount , a.l_current_amount) = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0)
     THEN 0
			ELSE (CASE
				WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsus.en_untransfered_invest + tsus.en_buy_balance +
               tsus.EN_BUY_FEE),
               nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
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
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.EN_BUY_FEE,(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(
a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)/ nvl(tsus.l_current_amount , a.l_current_amount)/(decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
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
			OR d.c_asset_class = ''5'')
     THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
   CASE
			WHEN (a.l_current_amount = 0)
			OR(decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE
       (CASE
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
			END)/ a.l_current_amount /(decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)))
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)/ abs(a.l_current_amount)/ decode(
     d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1))
		END
	END EN_COST_PRICE_TURN,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN
     0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'',
     o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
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
			END) / a.l_current_amount /(decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)))
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE
     (nvl(a.en_current_cost, 0)+ a.en_real_buy_fee )/(abs(a.l_current_amount)* decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)))
		END
	END EN_COST_PRICE_WITH_FEE,
	0 EN_COST_RATIO,
	0 EN_COST_TOTAL_VALUE_RATIO,
	sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no,
      b.l_fund_id, b.l_set_no) EN_CURRENCY_RATE,
	a.en_current_impawn_amount EN_CURRENT_IMPAWN,
	nvl(a.EN_CURRENT_QUOTE_IMPAWN_AMOUNT, 0) EN_CURRENT_QUOTE_IMPAWN_AMOUNT,
	nvl(h.en_curr_face_price, 0) EN_CURR_FACE_PRICE,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (a.l_current_amount + a.l_sale_amount -decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))= 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0)
     THEN 0
			ELSE (a.EN_UNTRANSFERED_INVEST -decode(d.c_Asset_Class, ''3'', 0, nvl(a.en_res_untransfered_invest, 0))+ a.en_buy_balance + a.EN_BUY_FEE + a.en_interest_invest + a.L_BUY_AMOUNT * nvl(
     h.en_bond_interest * (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY
     k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type
     AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1)), 0.00)) * a.l_sale_amount /(a.l_current_amount +
     a.l_sale_amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
		END
		ELSE CASE
			WHEN
     (a.l_current_amount = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END EN_DAY_SALE_JZCB,
	CASE
		WHEN a.l_current_amount + a.l_sale_amount <> 0 THEN a.en_dividend -
                     nvl(a.l_sale_amount, 0)* a.en_dividend /(a.l_current_amount + a.l_sale_amount)
		ELSE 0
	END EN_DIVIDEND,
	Round(decode(Nvl(g.En_Fund_Value, 0), 0, 0,(((CASE
     WHEN d.c_asset_class = ''b'' AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
     WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
     WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN abs(a.l_Current_Amount) ELSE a.l_current_amount END) * Sf_Currency_Rate_Gz(a.l_date, d.VC_TRADE_CURRENCY_NO,
     b.vc_currency_no, b.l_fund_id, b.l_set_no) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') - a.en_value_yesterday * Sf_Currency_Rate_Gz(sf_get_tradedate(a.l_date, -1, 2, d.c_market_no, a.l_fund_id),
     d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) + ((a.en_sale_balance -
     a.en_buy_balance)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id,
     b.l_set_no) + Nvl(f.en_today_dividend, 0)) ) / g.en_fund_value) * 100, 4) EN_DWYX_RATIO,
	0 EN_ESG_GRADE,
	nvl(h.en_exist_limite, 0) EN_EXIST_LIMITE,
	a.l_current_amount * sf_get_impair_price(a.l_fund_id, a.vc_inter_code, a.l_date) EN_EXPECTED_IMPAIRMENT_LOSS,
	nvl(h.en_face_price, 0) EN_FACE_PRICE,
	h.en_fair_yield_ratio * 100 EN_FAIR_YIELD_RATIO,
	decode(d.c_asset_class,''3'',round(CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
         (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
     CASE
			WHEN (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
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
			END)
		END
		ELSE CASE
			WHEN(a.l_current_amount = 0)
			OR
         (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE
         nvl(a.en_current_cost, 0)
		END
	END, 2),0) EN_FINANCE_INVEST,
	(CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE
		WHEN
         d.c_market_no = ''Y''
			AND d.c_stock_type = ''R'' THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN nvl(tres.en_restricted_value, 0)
			ELSE CASE
				WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN
         (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * (sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2''))
				ELSE 0
			END
		END) EN_FINANCE_VALUE,
	0 EN_FLOAT_JJPROFIT_BB,
	0 EN_FLOAT_PROFIT,
	0 EN_FLOAT_PROFIT_RATIO,
	0 EN_FLOAT_PROFIT_RATIO_BB,
	0 EN_FLOAT_PROFIT_RATIO_FQ,
	0 EN_FLOAT_PROFIT_RATIO_VALUE,
	0 EN_FLOAT_PROFIT_TURN,
	0 EN_FLOAT_PROFIT_TURN_BB,
	0 EN_FLOAT_QJPROFIT_BB,
	0 EN_FLOAT_RATIO_TRUN,
	g.en_fund_value EN_FUND_VALUE,
	a.en_impawn_amount EN_IMPAWN_AMOUNT,
	nvl(a.En_Interest_Gain, 0) EN_INTEREST_GAIN,
	0 EN_INTEREST_GAIN_YSX,
	decode(d.c_Asset_Class, ''3'',nvl(a.en_interest_invest, 0), 0) EN_INTEREST_INVEST,
	NVL(CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN
    0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (a.l_current_amount + a.l_sale_amount = 0) THEN
    0
			ELSE (a.en_interest_invest + a.L_BUY_AMOUNT * nvl(h.EN_TODAY_INTEREST * (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00))
     FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex
     WHERE k.l_date = d.l_date
       AND k.c_stock_type = d.c_stock_type
       AND k.c_tax_type = b.c_tax_type
       AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'')
       AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+)
AND rownum = 1)), 0.00)) * a.l_current_amount / (a.l_current_amount + a.l_sale_amount)
		END
		ELSE 0
	END,0) EN_INTEREST_INVESTN,
	nvl(a.en_interest_profit, 0) EN_INTEREST_PROFIT,
	CASE WHEN d.c_asset_class = ''9'' THEN 0 ELSE CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
     (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'',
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
			END)
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR
     (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE
     nvl(a.en_current_cost, 0)
		END
	END END EN_INVEST,
	0 EN_INVEST_ASSET_RATIO,
	CASE WHEN d.c_asset_class = ''9'' THEN 0 ELSE round(CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
     (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'',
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
			END)
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR
     (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE
     nvl(a.en_current_cost, 0)
		END
	END * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no),4) END EN_INVEST_BB,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'')
       THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'',
       o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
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
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class,
       ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END EN_INVEST_WITH_FEE,
	(CASE
		WHEN (d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'')
		OR (d.c_asset_class = ''c'') THEN
     sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'')
		ELSE decode(d.c_asset_class, ''3'', decode(h.c_net_price, 0, nvl(d.en_last_price, 0) - nvl(h.en_today_interest, 0),
     nvl(d.en_last_price, 0)), d.en_last_price)
	END) EN_JJ,
	0 EN_JJCB,
	decode(d.c_asset_class,''9'',0,CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
     (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
				WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsus.en_untransfered_invest + tsus.en_buy_balance +
               tsus.EN_BUY_FEE),
               nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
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
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.EN_BUY_FEE,(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(
a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class,
     ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END) EN_JJCB_BB,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
     (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
				WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsus.En_Real_Cost + tsus.en_buy_balance +
               tsus.EN_real_BUY_FEE),
               nvl(a.En_Real_Cost + a.en_buy_balance + a.EN_real_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (nvl(tsus.En_Real_Cost + tsus.en_buy_balance +
                tsus.EN_real_BUY_FEE,
                nvl(a.En_Real_Cost + a.en_buy_balance + a.EN_real_BUY_FEE,
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE nvl(tsus.En_Real_Cost + tsus.en_buy_balance + tsus.EN_real_BUY_FEE,(a.En_Real_Cost + a.en_buy_balance + a.EN_real_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsus.En_Real_Cost + tsus.en_buy_balance +
                tsus.EN_real_BUY_FEE,(
a.En_Real_Cost +
          a.en_buy_balance +
          a.EN_real_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class,
     ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END EN_JJCB_BB_WITH_FEE,
	case when d.c_asset_class = ''3'' and INSTR(d.VC_MIXED_TYPE,''6'') = 0 then round(CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN
     (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit,
     nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
				WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsus.en_untransfered_invest + tsus.en_buy_balance +
               tsus.EN_BUY_FEE),
               nvl(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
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
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.EN_BUY_FEE,(a.en_untransfered_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(
a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class,
     ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END,2) ELSE 0 END EN_JJCB_ZQ_BB,
	0 EN_JJFY,
	case when d.c_asset_class = ''3'' and INSTR(d.VC_MIXED_TYPE,''6'') = 0 then round((CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''1'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE
		WHEN
     d.c_market_no = ''Y''
			AND d.c_stock_type = ''R'' THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN nvl(tres.en_restricted_value, 0)
			ELSE CASE
				WHEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 )
					AND d.c_asset_class <> ''3'' THEN
     (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * (sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') )
					ELSE 0
				END
			END),2) ELSE 0 END EN_JJSZ,
	round(d.en_last_price, 4) EN_LAST_PRICE,
	0 EN_LOST_RATIO,
	0 EN_LOST_RATIO_BB,
	0 EN_LOST_RATIO_OLD,
	0 EN_LOST_RATIO_TURN,
	0 EN_LOST_RATIO_VALUE,
	0 EN_LT_VALUE,
	0 EN_MATURITY_ADJUST,
	0 EN_MATURITY_ADJUST_XQ,
	nvl(a.EN_NET_GAIN, 0) EN_NET_GAIN,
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
	a.en_pre_impawn_amount EN_PRE_IMPAWN_AMOUNT,
	nvl(a.EN_PRE_QUOTE_IMPAWN_AMOUNT, 0) EN_PRE_QUOTE_IMPAWN_AMOUNT,
	nvl(a.EN_PRE_QUOTE_RETURN_AMOUNT, 0) EN_PRE_QUOTE_RETURN_AMOUNT,
	a.en_pre_return_amount EN_PRE_RETURN_AMOUNT,
	nvl(h.en_publish_price, 0) EN_PUBLISH_PRICE,
	sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''2'', ''6'', 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') EN_QJ,
	0 EN_QJCB,
	0 EN_QJCB_BB,
	0 EN_QJFY,
	CASE WHEN d.c_asset_class = ''3'' AND instr(d.VC_MIXED_TYPE, ''6'') = 0 THEN round((CASE WHEN d.c_asset_class = ''b'' AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
     WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
     WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount) ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''2'', ''6'', 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') +
     (CASE WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN 0 WHEN d.c_asset_class IN (''2'', ''4'') THEN nvl(tres.en_restricted_value, 0)
     ELSE CASE WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0
     THEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END END), 2) ELSE 0 END EN_QJSZ,
	0 EN_QJSZBJZ,
	0 EN_RAISEANDFALL,
	nvl(a.EN_real_BUY_FEE, 0) EN_REAL_BUY_FEE,
	nvl(tsus.EN_real_BUY_FEE, a.EN_real_BUY_FEE * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_REAL_BUY_FEE_BB,
	Nvl(a.En_Real_Cost, 0) EN_REAL_COST,
	nvl(h.en_real_interest, 0) EN_REAL_INTEREST,
	nvl(a.EN_real_SALE_FEE, 0) EN_REAL_SALE_FEE,
	nvl(tsus.EN_real_SALE_FEE, a.EN_real_SALE_FEE * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_REAL_SALE_FEE_BB,
	CASE
		WHEN d.c_asset_class = ''2'' THEN d.en_repay_year
	END EN_REPAY_YEAR,
	a.en_return_amount EN_RETURN_AMOUNT,
	0 EN_RETURN_RATE,
	0 EN_RETURN_RATE_NEW,
	nvl(case when a.c_market_no in (''o'', ''n'') then tsus.EN_SALE_BALANCE else a.EN_SALE_BALANCE end ,0 ) EN_SALE_BALANCE,
	round((CASE WHEN d.c_asset_class = ''3'' THEN a.EN_SALE_BALANCE +
     nvl(h.en_bond_interest * (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1
     ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type AND
     (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1))* a.L_SALE_AMOUNT, 0.00) ELSE a.EN_SALE_BALANCE END), 2) EN_SALE_BALANCE_QJ,
	decode(a.l_sale_amount, 0, 0, a.en_sale_balance /(a.l_sale_amount
      * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)), nvl(tf.l_multiple, 1)))) EN_SALE_PRICE,
	CASE
		WHEN d.c_asset_class = ''3'' THEN decode(a.l_sale_amount, 0, 0, a.en_sale_balance /
     (a.l_sale_amount * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)),
     nvl(tf.l_multiple, 1)))+ nvl(h.en_bond_interest * (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1
     ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex WHERE k.l_date = d.l_date AND k.c_stock_type = d.c_stock_type AND k.c_tax_type = b.c_tax_type
     AND (k.c_market_no = d.c_market_no OR k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND d.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1)), 0.00))
		ELSE decode(a.l_sale_amount, 0, 0,
     a.en_sale_balance /(a.l_sale_amount * decode(d.c_asset_class, ''a'', decode(o.L_MULTIPLIER_UNIT, 0, 1, nvl(o.L_MULTIPLIER_UNIT, 1)),
     nvl(tf.l_multiple, 1))))
	END EN_SALE_PRICE_QJ,
	decode(nvl(g.en_fund_value, 0), 0, 0, a.en_sale_balance * sf_Currency_Rate_GZ(a.l_date,
d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) / g.en_fund_value * 100) EN_SALE_RATIO,
	Nvl(a.EN_SALE_REAL_COST, 0) EN_SALE_REAL_COST,
	nvl(case when d.c_market_no in (''o'', ''n'') then 0 else a.en_sale_unsettle_balance end,0) EN_SALE_UNSETTLE_BALANCE,
	nvl(f.en_shareout_price, 0) EN_SHAREOUT_PRICE,
	Nvl(abs(a.l_current_amount) * d.en_face_values, 0) EN_STOCK_VALUES,
	CASE
		WHEN nvl(d.l_total_amount, 0) = 0 THEN
    0
		ELSE a.l_current_amount * 100 / nvl(d.l_total_amount, 0)
	END EN_STORE_RATIO,
	nvl(f.en_today_dividend, 0) EN_TODAY_DIVIDEND,
	0 EN_TODAY_FLOAT_PROFIT,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN a.en_today_profit
		ELSE a.en_sale_balance - a.en_sale_fee - a.l_sale_amount * (CASE
			WHEN
     decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0), nvl(tf.l_multiple, 1)) = 0 THEN 0
			ELSE (CASE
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
			END ) / decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0),
     nvl(tf.l_multiple, 1))
		END) * decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0), nvl(tf.l_multiple, 1))
	END EN_TODAY_MOVE_PROFIT,
	round(CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN a.en_today_profit
		ELSE nvl(tsus.en_sale_balance, a.en_sale_balance * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) - nvl(tsus.en_sale_fee, a.en_sale_fee * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no))
   - nvl(tsus.l_sale_amount, a.l_sale_amount) * (CASE
			WHEN decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0), nvl(tf.l_multiple, 1)) = 0 THEN 0
			ELSE
      ( CASE
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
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
                    0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE
        (CASE
					WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsus.en_untransfered_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(a.en_untransfered_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END) / decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0),
     nvl(tf.l_multiple, 1))
		END) * decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0), nvl(tf.l_multiple, 1))
	END,2) EN_TODAY_MOVE_PROFIT_BB,
	0 EN_TODAY_MOVE_PROFIT_H_FEE_QJ,
	0 EN_TODAY_MOVE_PROFIT_QJ,
	(CASE
		WHEN d.c_asset_class IN (''2'', ''4'') THEN round(sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) * ((a.EN_SALE_BALANCE - a.L_SALE_AMOUNT * d.en_yesterday_close_price) + decode(a.L_BUY_AMOUNT, 0, 0,(a.L_BUY_AMOUNT * (d.en_last_price - a.EN_BUY_BALANCE / a.L_BUY_AMOUNT))) + ((a.l_current_amount - a.L_BUY_AMOUNT)*(d.en_last_price - d.en_yesterday_close_price ))), 2)
	END) EN_TODAY_MOVE_PROFIT_STOCK,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
    a.en_today_profit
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
	0 EN_TODAY_PROFIT,
	0 EN_TODAY_PROFIT_BB,
	0 EN_TODAY_PROFIT_FEE_BB,
	CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN a.en_today_profit
		ELSE nvl((tsus.en_sale_balance - tsus.en_sale_fee),(a.en_sale_balance - a.en_sale_fee)* sf_Currency_Rate_GZ(a.l_date,
     d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) - nvl(tsus.l_sale_amount, a.l_sale_amount) * ( CASE
			WHEN d.c_asset_class IN (''2'', ''4'') THEN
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
           (nvl(tsus.en_turn_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,
                nvl(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                   nvl(a.l_stgplc_frozen_amount, 0))))
			END)
			ELSE
        (CASE
				WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
				ELSE
          nvl(tsus.en_turn_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
			END)
		END)
	END EN_TODAY_PROFIT_TURN_BB,
	0 EN_TODAY_PROFIT_TURN_FEE_BB,
	0 EN_TODAY_PROFIT_WITH_FEE_BB,
	(nvl(f.en_today_dividend, 0) + nvl(f.en_total_dividend, 0)) EN_TOTAL_DIVIDEND,
	nvl(a.en_real_buy_fee + a.en_real_sale_fee, 0) EN_TOTAL_FEE,
	0 EN_TOTAL_PROFIT,
	0 EN_TOTAL_PROFIT_BB,
	0 EN_TOTAL_PROFIT_BB_WITH_FEE,
	0 EN_TOTAL_PROFIT_FEE_BB,
	0 EN_TOTAL_PROFIT_QJ,
	0 EN_TOTAL_PROFIT_QJ_WITH_FEE,
	0 EN_TOTAL_PROFIT_TURN,
	0 EN_TOTAL_PROFIT_TURN_BB,
	0 EN_TOTAL_PROFIT_TURN_FEE_BB,
	0 EN_TOTAL_PROFIT_TURN_WITH_FEE,
	0 EN_TOTAL_PROFIT_WITH_FEE,
	a.EN_TRADE_BALANCE EN_TRADE_BALANCE,
	a.EN_TRADING_FEE EN_TRADING_FEE,
	nvl(tsus.EN_TRADING_FEE, a.EN_TRADING_FEE * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_TRADING_FEE_BB,
	nvl(a.en_turn_interest_invest, 0) EN_TURN_INTEREST_INVEST,
	nvl(round((nvl(a.en_turn_interest_invest, 0)
		+ nvl(a.l_buy_amount, 0)
			* nvl(decode(a.c_market_no, ''5'', h.en_bond_interest,
			            nullif(h.en_bond_interest, 0)),
			      nvl(h.en_next_bond_interest, 0))
			* nvl(h.en_curr_face_price, 100) / 100)
		* nvl(a.l_current_amount, 0)
		/ nullif(nvl(a.l_current_amount, 0) + nvl(a.l_sale_amount, 0), 0), 2), 0) EN_INTR_COST,
	nvl(a.en_turn_interest_profit, 0) EN_TURN_INTEREST_PROFIT,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'')
       THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN CASE
			WHEN (decode(d.c_asset_class, ''a'',
       o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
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
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'',
       o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE nvl(a.en_current_cost, 0)
		END
	END EN_TURN_INVEST,
	CASE
		WHEN (d.c_stock_type IN (''8'', ''9'')
			OR d.c_asset_class = ''5'') THEN 0
		WHEN (d.c_asset_class <> ''9''
			AND NOT (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
     CASE
			WHEN (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN 0
			ELSE (CASE
				WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0
				WHEN d.c_asset_class IN (''2'', ''4'') THEN
           nvl((tsus.en_turn_invest + tsus.en_buy_balance +
               tsus.EN_BUY_FEE),
               nvl(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE,
                   0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                    a.l_Current_Amount + a.l_sale_amount) -
               decode(a.c_position_flag,
                       ''8'',
                       (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                       (nvl(a.l_restricted_amount, 0) + nvl(a.l_stgplc_temp_frozen_amount, 0)-
                       nvl(a.l_stgplc_frozen_amount, 0)))) = 0 THEN
           0
					ELSE
           (nvl(tsus.en_turn_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,
                nvl(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE,
                    0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - nvl(a.en_res_untransfered_invest, 0) * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
           (nvl(tsus.l_Current_Amount + tsus.l_sale_amount,
                a.l_Current_Amount + a.l_sale_amount) -
           decode(a.c_position_flag,
                   ''8'',
                   (nvl(a.l_stgplc_frozen_amount, 0) - nvl(a.l_stgplc_temp_frozen_amount, 0)),
                   (nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0) -
                   nvl(a.l_stgplc_frozen_amount, 0))))
				END)
				ELSE nvl(tsus.en_turn_invest + tsus.en_buy_balance + tsus.EN_BUY_FEE,(a.en_turn_invest + a.en_buy_balance + a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) - a.l_sale_amount * (CASE
					WHEN nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
              a.l_sale_amount) = 0 THEN
          0
					ELSE
          nvl(tsus.en_turn_invest + tsus.en_buy_balance +
                tsus.EN_BUY_FEE,(
a.en_turn_invest +
          a.en_buy_balance +
          a.EN_BUY_FEE)* sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no) ) /
          nvl(tsus.l_Current_Amount + tsus.l_sale_amount, a.l_Current_Amount +
          a.l_sale_amount)
				END)
			END)
		END
		ELSE CASE
			WHEN (a.l_current_amount = 0)
			OR (decode(d.c_asset_class, ''a'', o.l_Multiplier_Unit, nvl(tf.l_multiple, 1)) = 0) THEN
     0
			ELSE nvl(a.en_current_cost * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no), 0)
		END
	END EN_TURN_INVEST_BB,
	a.EN_TURN_INVEST EN_TURN_INVEST_QC,
	a.en_turn_profit + CASE
		WHEN d.C_STOCK_TYPE IN (''8'', ''9'')
		OR d.c_asset_class = ''5'' THEN 0
		WHEN (d.c_asset_class = ''9''
			OR (d.c_asset_class = ''a''
				AND d.c_market_no = ''9''
				AND ''0'' = ''1'')) THEN
    a.en_today_profit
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
	END EN_TURN_PROFIT,
	nvl(tsus.en_turn_profit, a.en_turn_profit * sf_Currency_Rate_GZ(a.l_date, d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no)) EN_TURN_PROFIT_BB,
	0 EN_TURN_PROFIT_WITH_FEE,
	CASE
		WHEN nvl(d.l_turnover_amount, 0) = 0 THEN
    0
		ELSE a.l_current_amount * 100 / nvl(d.l_turnover_amount, 0)
	END EN_TURN_RATIO,
	a.EN_UNCARRYOVER_REAL_COST EN_UNCARRYOVER_REAL_COST,
	nvl(a.en_uncarryover_trading_fee, 0) EN_UNCARRYOVER_TRADING_FEE,
	a.en_untransfered_invest EN_UNTRANSFERED_INVEST,
	decode(d.en_yesterday_close_price, 0, 0,
        (d.en_max_price - en_min_price) / d.en_yesterday_close_price * 100) EN_UPDOWN_RATIO,
	0 EN_VALUATE_CONVEXITY,
	nvl(h.EN_VALUATE_DURATION, 0) EN_VALUATE_DURATION,
	CASE
		WHEN d.c_asset_class = ''3'' THEN nvl(h.EN_VALUATE_POINT_VALUE, 0)
		WHEN d.c_stock_type = ''W'' THEN nvl((SELECT max(bd.EN_VALUATE_POINT_VALUE)
FROM TBONDPROPERTY bd WHERE bd.vc_inter_code = tf.vc_ctd_code), 0)
		ELSE 0
	END EN_VALUATE_POINT_VALUE,
	0 EN_VALUATION_FULL,
	0 EN_VALUATION_PROFIT,
	(CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE
		WHEN
     d.c_market_no = ''Y''
			AND d.c_stock_type = ''R'' THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN nvl(tres.en_restricted_value, 0)
			ELSE CASE
				WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN
     (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * (sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2''))
				ELSE 0
			END
		END) EN_VALUE,
	CASE WHEN d.c_stock_type in (''h'',''C'',''a'',''k'',''Z'') THEN 0 ELSE round(((CASE
		WHEN d.c_asset_class = ''b''
			AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
			WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
			WHEN d.c_market_no = ''Y''
				AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount)
				ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))))
			END ) * (CASE WHEN d.c_asset_class = ''9'' AND a.c_position_flag = ''2'' THEN -1 ELSE 1 END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') +
     (CASE
		WHEN d.c_market_no = ''Y''
			AND d.c_stock_type = ''R'' THEN 0
			WHEN d.c_asset_class IN (''2'', ''4'') THEN nvl(tres.en_restricted_value, 0)
			ELSE CASE
				WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN
     (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'')
				ELSE 0
			END
		END) )* sf_Currency_Rate_GZ(a.l_date,
     d.VC_TRADE_CURRENCY_NO, b.vc_currency_no, b.l_fund_id, b.l_set_no),2) END EN_VALUE_CURRENCY,
	0 EN_VALUE_PER_ASSETVALUE,
	0 EN_VALUE_RATE_AMOUNT,
	0 EN_VALUE_RATIO,
	CASE
		WHEN sum((CASE
     WHEN d.c_asset_class = ''b'' AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
     WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
     WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount) ELSE
     (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN 0 ELSE CASE
	   WHEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) <> 0
	   THEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END END)) OVER(PARTITION BY a.l_fund_id) = 0 THEN
     0
		ELSE round((CASE
     WHEN d.c_asset_class = ''b'' AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
     WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
     WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN
     abs(a.l_current_amount) ELSE (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END)
	   * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN 0 ELSE
	   CASE WHEN (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) <> 0 THEN
	  (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END END), 2)* 100 /
     sum((CASE
     WHEN d.c_asset_class = ''b'' AND d.c_stock_type = ''18'' THEN a.L_CURRENT_AMOUNT * 1000
     WHEN d.c_asset_class = ''c'' THEN a.L_CURRENT_AMOUNT * decode(a.c_Position_Flag, ''1'', 1, ''2'', -1, 0) * sf_gold_multiple(a.vc_inter_code)
     WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN abs(a.l_current_amount) ELSE
    (a.l_Current_Amount-decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) END) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, b.c_value_class, ''1'', b.c_out_bond_type, 0, a.l_basecombi_id, ''1'', b.l_business_date, b.c_invest_direction, b.c_long_stop_type, b.c_etf_value_type, b.c_accountant_type, b.c_bond_stop_type, b.c_calculate_type, b.c_class_bond_type, d.c_Market_No, d.c_Stock_Type, d.Vc_Busin_Classes, d.Vc_Mixed_Type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, d.Vc_Asset_Relative_Code, d.c_Stop_Flag, d.l_total_lock_days, d.l_left_lock_days, d.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, b.c_exchange_abs_type, b.c_bank_abs_type, b.c_exchange_net_type, 0, d.vc_reference_fa_code, a.c_position_flag, b.c_inactive_type, d.c_trade_active, b.c_zq_gzms, b.c_yhjzq_price_source, b.c_jyszq_price_source, 1, '''' , b.C_JYSSMZ_VALUE_TYPE , b.C_GZXYZR_VALUE_TYPE , b.l_valuemodel_id, d.en_zzd_price , d.en_zzd_price2 , d.en_zz_price , d.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', d.l_market_deal_amount, d.l_listing_date, d.en_issuer_price, d.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', b.c_bankbond_gz_decimal, b.l_sjsgzj_ws, b.l_shzqgzj_ws, b.l_sjskzzgzj_wz, b.c_jysqjjyzq_value_mode, b.l_shsmz_ws, b.l_shkzzgzj_ws, b.c_yxg_price_source, b.c_resaccount_type, b.c_auprice_value_type, b.c_shau_value_type, b.c_tax_type, ''-2'', ''-2'') + (CASE WHEN d.c_market_no = ''Y'' AND d.c_stock_type = ''R'' THEN 0 ELSE CASE
	   WHEN decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0 THEN
	  (decode(d.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type, d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END END)) OVER(PARTITION BY a.l_fund_id)
	END EN_VALUE_RATIO1,
	nvl(h.en_year_rate * 100, 0) EN_YEAR_RATE,
	d.en_yesterday_close_price EN_YESTERDAY_CLOSE_PRICE,
	d.en_yesterday_close_price EN_YESTERDAY_CLOSE_PRICE_1,
	a.en_value_yesterday EN_YESTERDAY_VALUE,
	a.EN_ACCUMULATE_PROFIT EN_YESTODAY_TOTAL_PROFIT,
	0 EN_ZONGTI_PROFIT_BB,
	nvl(d.EN_ZZD_PRICE, 0) EN_ZZD_PRICE,
	0 EN_ZZ_FAIR_YIELD_RATIO,
	nvl(d.EN_ZZ_PRICE, 0) EN_ZZ_PRICE,
	a.l_buy_amount - a.l_sale_amount L_ABSBUY_AMOUNT,
	nvl(f.l_dividend_right_amount + f.l_today_shareout + f.l_total_shareout +
     f.l_uncirculated_amount + f.l_yjuncirculated_amount, 0) L_ALL_UNCIRCULATED_AMOUNT,
	a.l_current_amount L_AMOUNT,
	i.l_asset_id L_ASSET_ID,
	a.L_BASECOMBI_ID L_BASECOMBI_ID,
	to_char(nvl(h.l_begincal_date, 0)) L_BEGINCAL_DATE,
	(Nvl(a.l_begin_amount, 0) + Nvl(f.l_Today_Dividend_Right_Amount, 0)) L_BEGIN_AMOUNT,
	a.L_BUY_AMOUNT L_BUY_AMOUNT,
	nvl(case when a.c_market_no in (''o'', ''n'') then 0 else a.l_buy_unsettle_amount end,0) L_BUY_UNSETTLE_AMOUNT,
	d.L_CUSTOMIZE_ISSUER_ID L_CUSTOMIZE_ISSUER_ID,
	to_char(a.l_date) L_DATE,
	nvl(f.l_dividend_right_amount, 0) L_DIVIDEND_RIGHT_AMOUNT,
	to_char(nvl(h.l_end_date, 0)) L_END_DATE,
	'' '' L_END_OR_OPERATION_DATE,
	a.l_frozen_amount L_FROZEN_AMOUNT,
	a.l_fund_id L_FUND_ID,
	to_char(h.l_investor_operation_date) L_INVESTOR_OPERATION_DATE,
	decode(sign(h.l_end_date - h.l_date), -1, 0,
        sf_date_diff(h.l_date, h.l_end_date)) L_LEFT_DAYS,
	decode(sign(h.l_end_date - h.l_date),-1, 0, sf_date_diff(h.l_date, h.l_end_date) / 365) L_LEFT_DAYS_YEAR,
	sf_get_bond_remainday(h.l_end_date, h.L_INVESTOR_OPERATION_DATE,
       h.L_PUBLISHER_OPERATION_DATE, h.C_INTEREST_TYPE, h.L_BEGINCAL_DATE, h.EN_PAY_INTEVAL,
        greatest(to_date(to_char(h.l_date), ''yyyyMMdd''), to_date(to_char(h.l_begincal_date), ''yyyyMMdd'')), 1, 0, h.C_INVESTOR_OPERATION_TYPE,
       h.C_PUBLISHER_OPERATION_TYPE, h.L_NEXT_RATECHANGE_DATE, h.L_NEXTPAYMENT_DATE) L_LEFT_TERM,
	sf_get_bond_remainday(h.l_end_date, h.L_INVESTOR_OPERATION_DATE, h.L_PUBLISHER_OPERATION_DATE,
     h.C_INTEREST_TYPE, h.L_BEGINCAL_DATE, h.EN_PAY_INTEVAL,
	 greatest(to_date(to_char(h.l_date), ''yyyyMMdd''), to_date(to_char(h.l_begincal_date), ''yyyyMMdd'')), 1, 0, h.C_INVESTOR_OPERATION_TYPE,
h.C_PUBLISHER_OPERATION_TYPE, h.L_NEXT_RATECHANGE_DATE, h.L_NEXTPAYMENT_DATE) / 365 L_LEFT_TERM_YEAR,
	'' '' L_LISTING_DATE,
	0 L_LTSTOCK_AMOUNT,
	to_char(nvl(h.l_market_date, decode(d.c_asset_class, ''2'', d.L_LISTING_DATE, 0))) L_MARKET_DATE,
	d.vc_mother_company_ids L_MOTHER_COMPANY_ID,
	decode(d.c_asset_class, ''a'', nvl(o.l_multiplier_unit, 0),
        nvl(tf.l_multiple, 1)) L_MULTIPLE,
	nvl(f.l_new_right_amount, 0) L_NEW_RIGHT_AMOUNT,
	0 L_NEXTPAYMENT_DATE,
	to_char(sf_next_interest_date(h.l_begincal_date, h.en_pay_inteval)) L_NEXT_INTEREST_DATE,
	0 L_OCI_AMOUNT,
	CASE
		WHEN h.c_pay_capital_type = ''2'' THEN (
		SELECT
			min(t.l_pay_date) l_pay_date
		FROM
			tbondpayratio t
		WHERE
			t.l_pay_date >= a.l_date
			AND t.vc_inter_code = a.vc_inter_code)
	END L_PAY_DATE,
	a.L_PREBUY_AMOUNT L_PREBUY_AMOUNT,
	a.L_PRESALE_AMOUNT L_PRESALE_AMOUNT,
	to_char(h.l_publisher_operation_date) L_PUBLISHER_OPERATION_DATE,
	to_char(nvl(h.l_publish_date, 0)) L_PUBLISH_DATE,
	0 L_REDEEM_DAYS,
	a.L_RESTRICTED_AMOUNT L_RESTRICTED_AMOUNT,
	0 L_RESTRICTED_AMOUNT_1,
	0 L_RESTRICTED_AMOUNT_2,
	0 L_RESTRICTED_AMOUNT_3,
	0 L_RESTRICTED_AMOUNT_4,
	0 L_RESTRICTED_AMOUNT_5,
	'' '' L_RSEND_DATE,
	a.L_SALE_AMOUNT L_SALE_AMOUNT,
	nvl(case when a.c_market_no in (''o'', ''n'') then 0 else a.l_sale_unsettle_amount end,0) L_SALE_UNSETTLE_AMOUNT,
	nvl(f.l_shareout_right, 0) L_SHAREOUT_RIGHT,
	0 L_T0_INSAMOUNT,
	a.l_t1_frozen_amount L_T1_FROZEN_AMOUNT,
	0 L_T1_INSAMOUNT,
	a.l_t1_temp_frozen_amount L_T1_TEMP_FROZEN_AMOUNT,
	0 L_TBDC_BOND_AMOUNT,
	a.l_temp_frozen_amount L_TEMP_FROZEN_AMOUNT,
	a.l_temp_unfrozen_amount L_TEMP_UNFROZEN_AMOUNT,
	nvl(f.L_TODAY_DIVIDEND_RIGHT_AMOUNT, 0) L_TODAY_DIVIDEND_RIGHT_AMOUNT,
	nvl(f.l_today_shareout, 0) L_TODAY_SHAREOUT,
	nvl(d.l_total_amount, 0) L_TOTAL_AMOUNT,
	(nvl(f.l_today_shareout, 0) + nvl(f.l_total_shareout, 0)) L_TOTAL_SHAREOUT,
	nvl(d.l_turnover_amount, 0) L_TURNOVER_AMOUNT,
	nvl(f.l_uncirculated_amount, 0) L_UNCIRCULATED_AMOUNT,
	a.L_UNFROZEN_AMOUNT L_UNFROZEN_AMOUNT,
	a.l_current_amount + a.l_unfrozen_amount - a.l_frozen_amount L_USABLE_AMOUNT,
	nvl(f.L_YJUNCIRCULATED_AMOUNT, 0) L_YJUNCIRCULATED_AMOUNT,
	h.l_zqhs_begindate L_ZQHS_BEGINDATE,
	h.l_zqhs_enddate L_ZQHS_ENDDATE,
	0 L_ZSSSL,
	d.c_asset_class VC_ASSET_NAME,
	i.vc_asset_name VC_ASSET_NAME2,
	i.vc_asset_no VC_ASSET_NO,
	'' '' VC_BANK_NAME,
	a.VC_BIND_SEAT VC_BIND_SEAT,
	d.vc_bloomberg_code VC_BLOOMBERG_CODE,
	c.vc_combi_name VC_COMBI_NAME,
	c.vc_combi_no VC_COMBI_NO,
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
	decode(a.c_market_no, ''6'', nvl(toc.VC_CHANNEL_NAME, ''直销''), a.VC_BIND_SEAT) VC_DAIX_ORG,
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
	tfk.VC_KIND_NAME VC_KIND_NAME,
	'' '' VC_LAYERING,
	d.vc_mixed_type VC_MIXED_TYPE,
	h.c_other_appraise_one VC_OTHER_APPRAISE_ONE,
	h.c_other_appraise_two VC_OTHER_APPRAISE_TWO,
	tm.vc_group_name VC_QRY_GROUP_NAME,
	b.vc_remarks VC_REMARKS,
	d.vc_report_code VC_REPORT_CODE,
	d.vc_ric_code VC_RIC_CODE,
	'' '' VC_SALE_CHANNEL,
	d.vc_sedol_code VC_SEDOL_CODE,
	a.vc_stockholder_id VC_STOCKHOLDER_ID,
	j.vc_stocktype_name VC_STOCKTYPE_NAME,
	d.vc_stock_name VC_STOCK_NAME /*From_Begin*/
FROM
	Tunitstock a,
	tstockinfo d ,
	TFUTURESINFO tf,
	toptionproperty o,
	TBONDPROPERTY h,
	TFUNDINFO b,
	TSPECSTOCK f,
	TCOMBI c,
	vfundasset g,
	vassetday k,
	TCUSTOMCLASS tc,
	TSTOCKTYPE j,
	tasset i,
	TFUTUREKIND tfk,
	tfundbonusoption tb,
	TSETTLEUNITSTOCK tsus,
	(
	SELECT
		tg.l_fund_id ,
		(CASE
			WHEN count(DISTINCT tm.vc_group_name) <= 1 THEN max(tm.vc_group_name)
			ELSE ''混合''
		END) AS vc_group_name
	FROM
		taccountgroup tm,
		tgroupfundcombi tg
	WHERE
		tm.l_group_id = tg.l_group_id
		AND tm.c_group_type = ''2''
	GROUP BY
		tg.l_fund_id ) tm,
	(
	SELECT
		l_date,
		l_unit_id,
		max(L_RSEND_DATE) L_RSEND_DATE,
		sum(decode(C_LOCKRESTRICTED_TYPE, ''1'', L_RESTRICTED_AMOUNT, 0)) L_RESTRICTED_AMOUNT_1,
		sum(decode(C_LOCKRESTRICTED_TYPE, ''2'', L_RESTRICTED_AMOUNT, 0)) L_RESTRICTED_AMOUNT_2,
		sum(decode(C_LOCKRESTRICTED_TYPE, ''3'', L_RESTRICTED_AMOUNT, 0)) L_RESTRICTED_AMOUNT_3,
		sum(decode(C_LOCKRESTRICTED_TYPE, ''4'', L_RESTRICTED_AMOUNT, 0)) L_RESTRICTED_AMOUNT_4,
		sum(decode(C_LOCKRESTRICTED_TYPE, ''5'', L_RESTRICTED_AMOUNT, 0)) L_RESTRICTED_AMOUNT_5
	FROM
		(
		SELECT
			a.l_date,
			a.l_unit_id,
			a.C_LOCKRESTRICTED_TYPE,
			sum(L_RESTRICTED_AMOUNT) L_RESTRICTED_AMOUNT,
			max(a.L_RSEND_DATE) L_RSEND_DATE
		FROM
			TRESTRICTEDSTOCK a
		WHERE
			a.C_LOCKRESTRICTED_TYPE IN (''1'', ''2'', ''3'', ''4'', ''5'')
		GROUP BY
			a.l_date,
			a.l_unit_id,
			A.C_LOCKRESTRICTED_TYPE)
	GROUP BY
		l_date,
		l_unit_id) trs,
	(
	SELECT
		VC_SEAT,
		max(VC_CHANNEL_NAME) VC_CHANNEL_NAME
	FROM
		TOUTCHANNELINFO
	WHERE
		C_STATUS = ''1''
	GROUP BY
		VC_SEAT) toc,
	TISSUER z1,
	TISSUER z,
	(
	SELECT
		a.l_date,
		a.l_unit_id,
		sum(nvl(a.l_restricted_amount, 0) * nvl(a.sf_get_discount_price, 0)) en_restricted_value
	FROM
		(
		SELECT
			/*+ all_rows*/
			a.l_date,
			a.l_unit_id,
			a.vc_inter_code,
			a.l_fund_id,
			a.l_basecombi_id,
			a.l_restricted_amount,
			(sf_get_discount_price(a.l_date, b.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, b.c_value_class, b.c_long_stop_type,
                               d.En_Avg_Price, d.En_Fair_Price2, d.En_Yesterday_Close_Price, d.En_Last_Price, d.c_Long_Stop_Flag, b.c_inactive_type, d.c_trade_active,
                               (1 - (CASE WHEN (instr('','' || b.vc_discount_restype || '','', '','' || a.c_lockrestricted_type || '','') > 0 OR
                                                 instr('','' || b.vc_discount_restype || '','', '','' || ''-1'' || '','') > 0) THEN nvl(tfc.en_flow_discount_ratio, 0)
                                     ELSE 0 END)), 0)) sf_get_discount_price
		FROM
			(
			SELECT
				a.l_date,
				a.l_unit_id,
				a.vc_inter_code,
				a.l_fund_id,
				a.l_basecombi_id,
				a.c_market_no,
				a.l_asset_id,
				a.c_position_flag,
				a.l_buy_amount,
				a.l_current_amount,
				a.l_sale_amount,
				a.vc_stockholder_id,
				a.vc_bind_seat,
				a.c_invest_type,
				trs.l_rsend_date,
				trs.l_restricted_amount,
				trs.c_lockrestricted_type
			FROM
				tunitstock a,
				TRESTRICTEDSTOCK trs
			WHERE
				a.l_unit_id = trs.l_unit_id
				AND a.l_date = trs.l_date) a,
			tstockinfo d,
			TFUNDINFO b,
			tflowdiscountratio tfc
		WHERE
			a.l_date = d.l_date
			AND a.vc_inter_code = d.vc_inter_code
			AND d.c_asset_class IN (''2'', ''4'')
				AND a.l_fund_id = b.l_fund_id
				AND a.L_RSEND_DATE = tfc.l_Rsend_Date(+)
				AND A.VC_INTER_CODE = tfc.vc_inter_code(+)
				AND ((a.l_buy_amount + a.l_sale_amount) <> 0
					OR a.l_current_amount <> 0 )
				AND a.l_basecombi_id IN (
				SELECT
					/*+ no_expend */
					DISTINCT op.l_basecombi_id
				FROM
					TOPFUNDRIGHT op
				WHERE
					1 = 1
					AND op.c_layer = ''3''
					AND op.l_operator_no = 1000
					AND instr(op.vc_rights, ''1'') > 0)
					AND EXISTS (
					SELECT
						1
					FROM
						toperator
					WHERE
						toperator.L_OPERATOR_NO = 1000
						AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || d.c_stock_type || '','')>0
							OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
						AND a.C_POSITION_FLAG NOT IN (''m'', ''c'', ''d'', ''i'', ''j'') ) a
	GROUP BY
		a.l_date,
		a.l_unit_id ) tres,
	(
	SELECT
		a.l_unit_id,
		a.l_date,
		sum(nvl(a.l_restricted_amount, 0)) l_oci_amount
	FROM
		TOCIRESTRICTEDSTOCK a
	WHERE
		1 = 1
	GROUP BY
		a.l_unit_id,
		a.l_date) toci
WHERE
	a.vc_inter_code = d.vc_inter_code
	AND a.l_date = d.l_date
	AND a.vc_inter_code = tf.vc_inter_code(+)
	AND a.vc_inter_code = o.vc_inter_code(+)
	AND a.vc_inter_code = h.vc_inter_code(+)
	AND a.l_fund_id = b.l_fund_id
	AND a.l_unit_id = f.l_unit_id(+)
	AND a.l_basecombi_id = c.l_combi_id
	AND a.l_fund_id = g.l_fund_id(+)
	AND a.l_asset_id = k.l_asset_id
	AND d.vc_inter_code = tc.vc_inter_code(+)
	AND tc.l_org_id(+) = 0
	AND d.c_stock_type = j.c_stock_type
	AND d.c_market_no = j.c_market_no
	AND a.l_asset_id = i.l_asset_id
	AND tf.l_kind_no = tfk.l_kind_no(+)
	AND a.l_basecombi_id = tb.l_basecombi_id(+)
	AND a.l_fund_id = tb.l_fund_id(+)
	AND a.c_invest_type = tb.c_invest_type(+)
	AND a.vc_inter_code = tb.vc_inter_code(+)
	AND a.vc_stockholder_id = tb.vc_trade_account(+)
	AND a.VC_INTER_CODE = TSUS.VC_INTER_CODE(+)
	AND a.L_BASECOMBI_ID = TSUS.L_BASECOMBI_ID(+)
	AND a.VC_STOCKHOLDER_ID = TSUS.VC_STOCKHOLDER_ID(+)
	AND a.VC_BIND_SEAT = TSUS.VC_BIND_SEAT(+)
	AND a.C_INVEST_TYPE = TSUS.C_INVEST_TYPE(+)
	AND a.C_POSITION_FLAG = TSUS.C_POSITION_FLAG(+)
	AND a.l_fund_id = tm.l_fund_id(+)
	AND a.l_unit_id = trs.l_unit_id(+)
	AND a.l_date = trs.l_date(+)
	AND a.VC_BIND_SEAT = toc.VC_SEAT(+)
	AND (CASE
		WHEN instr(d.VC_MOTHER_COMPANY_IDS, '','') > 1 THEN substr(d.VC_MOTHER_COMPANY_IDS, 0, instr(d.VC_MOTHER_COMPANY_IDS, '','') - 1)
		ELSE d.VC_MOTHER_COMPANY_IDS
	END) = z1.l_issuer_id(+)
	AND d.l_date = z1.l_date(+)
	AND d.l_company_id = z.l_issuer_id(+)
	AND d.l_date = z.l_date(+)
	AND a.l_unit_id = tres.l_unit_id(+)
	AND a.l_date = tres.l_date(+)
	AND a.l_unit_id = toci.l_unit_id(+)
	AND a.l_date = toci.l_date(+)
	AND c.c_combi_status NOT IN (''2'', ''3'')
	AND ((a.l_buy_amount + a.l_sale_amount) <> 0
		OR a.l_current_amount <> 0 )
	AND d.c_asset_class IN (''1'', ''2'', ''3'', ''4'', ''5'', ''6'', ''7'', ''8'', ''9'', ''D'', ''a'')
	and a.vc_inter_code not like ''%RQ'' and a.vc_inter_code not like ''%RZ'' and d.vc_report_code <> ''888880''
	and d.c_stock_type <> ''8''
	AND a.C_POSITION_FLAG NOT IN (''m'', ''c'', ''d'', ''i'', ''j'')
	AND rownum <= 50000) t where (:L_FUND_ID IS NULL OR LENGTH(:L_FUND_ID) = 0 OR INSTR('','' || :L_FUND_ID || '','', '','' || TO_CHAR(L_FUND_ID) || '','') > 0)
', 'DefaultInputProcessor', 'DefaultOutputProcessor', 'Y');

-- 初始化入参配置：当前库查询不传业务日期，仅按产品编号做外层过滤。
DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-combstkbal');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-combstkbal', 1, '产品编号', 'Y', 'PRODUCT_ID', NULL, 'L_FUND_ID');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-combstkbal', 2, '证券内码', 'Y', 'SCR_ID', NULL, 'VC_INTER_CODE');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-combstkbal', 3, '开始结束日期（,分割）', 'Y', 'BEGIN_END_DATE', NULL, 'L_DATE');

-- 初始化出参配置：参考 ZJ 产品资产查询的重点数值指标，不配置名称、类型和占比类指标。
DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-combstkbal');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 1, 'N', '业务日期', 'BUSIDATE', 'L_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 2, 'Y', '客户号', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 3, 'Y', '资产编号', 'PROJECT_ID', 'L_ASSET_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 4, 'Y', '组合编号', 'COMB_ID', 'L_BASECOMBI_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 5, 'Y', '交易市场', 'MKT_CODE', 'C_MARKET_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 6, 'Y', '证券代码', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 7, 'Y', '股东代码', 'SECUID', 'VC_STOCKHOLDER_ID', NULL, 'MKT_CODE=="003"?"HOLDER5":(MKT_CODE=="004" ? "HOLDER6" : SUB_BEFORE(SECUID,"_"))', NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 8, 'Y', '交易席位', 'SEAT_NO', 'VC_BIND_SEAT', NULL, 'MKT_CODE=="003"?"SEAT5":(MKT_CODE=="004"?"SEAT6":(MKT_CODE=="007"?"SEAT7":SEAT_NO))', NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 9, 'Y', '投资类型', 'FNC_TOOL_CLASS', 'C_INVEST_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 10, 'Y', '交易持仓类型', 'TRD_POSITION_TYPE', 'TRD_POSITION_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 11, 'Y', '交易持仓方向', 'TRD_POSITION_DIRECT', 'C_POSITION_FLAG', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 13, 'N', '期初报价质押数量', 'BEGIN_BID_PLEDGE_QTY', 'EN_CURRENT_QUOTE_IMPAWN_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 14, 'N', '期初质押数量', 'BEGIN_PLEDGE_QTY', 'EN_CURRENT_IMPAWN', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 15, 'N', '全价成本', 'BOND_FULLPRICE_COST', 'EN_QJCB_BB', '2', NULL, 'EN_JJCB_ZQ_BB+EN_INTR_COST');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 16, 'N', '全价浮盈', 'BOND_FULLPRICE_FLOAT_PROFIT', 'EN_QJSZ', '2', NULL, 'EN_QJSZ-EN_JJCB_ZQ_BB-EN_INTR_COST');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 17, 'N', '全价市值', 'BOND_FULL_PRICE_MKT_VAL', 'EN_QJSZ', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 18, 'N', '债券利息', 'BOND_INTR', 'EN_BOND_RATE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 19, 'N', '净价成本', 'BOND_NETPRICE_COST', 'EN_JJCB_ZQ_BB', '2', NULL, 'EN_JJCB_ZQ_BB');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 20, 'N', '净价浮盈', 'BOND_NETPRICE_FLOAT_PROFIT', 'EN_JJSZ', '2', NULL, 'EN_JJSZ-EN_JJCB_ZQ_BB');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 21, 'N', '净价市值', 'BOND_NETPRICE_MKT_VAL', 'EN_JJSZ', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 22, 'N', '当前成本', 'BUY_COST', 'EN_JJCB_BB', '2', 'BUY_COST', 'EN_JJCB_BB');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 23, 'N', '成本价', 'BUY_COST_PRICE', 'EN_COST_PRICE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 24, 'N', '非T日买入待交收', 'NON_T0_BUY_UNSETT', 'L_BUY_UNSETTLE_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 25, 'N', '非T日卖出待交收', 'NON_T0_SELL_UNSETT', 'L_SALE_UNSETTLE_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 26, 'N', '网下数量', 'OFFLINE_UNLIST_QTY', 'L_YJUNCIRCULATED_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 27, 'N', '网上数量', 'ONLINE_UNLIST_QTY', 'L_UNCIRCULATED_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 28, 'N', '当日入质数量', 'O_TD_BID_PLEDGE_IN_QTY', 'EN_IMPAWN_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 29, 'N', '当日出质数量', 'O_TD_BID_PLEDGE_OUT_QTY', 'EN_RETURN_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 30, 'N', '持仓数量', 'POSITION_QTY', 'L_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 31, 'N', '实现盈亏', 'REALIZE_PROFIT', 'EN_ACCUMULATE_PROFIT_BB', '2', NULL, 'EN_ACCUMULATE_PROFIT_BB+EN_TODAY_MOVE_PROFIT_BB');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 32, 'N', '当日配股数量', 'TD_ALLOTSTK_QTY', 'L_TODAY_SHAREOUT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 33, 'N', '累计配股数量', 'TOTAL_ALLOTSTK_QTY', 'L_TOTAL_SHAREOUT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 34, 'N', '当日买金额', 'TD_BUYAMT', 'EN_BUY_BALANCE', '2', NULL, 'EN_BUY_BALANCE');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 35, 'N', '当日买量', 'TD_BUY_QTY', 'L_BUY_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 36, 'N', '当日卖金额', 'TD_SELLAMT', 'EN_SALE_BALANCE', '2', NULL,'EN_SALE_BALANCE');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 37, 'N', '当日卖量', 'TD_SELL_QTY', 'L_SALE_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 38, 'N', '市值', 'TOTAL_MKT_VAL', 'EN_VALUE_CURRENCY', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-combstkbal', 41, 'N', '市值计算价', 'VALU_CALC_PRICE', 'EN_AVG_JJ_PRICE', '4', NULL, NULL);

COMMIT;
