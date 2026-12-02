-- ICC 数据迁移核对工具：O32/A8 场景配置脚本 (MySQL 兼容版)
-- 说明：本脚本仅初始化 O32 产品资产查询场景配置。
-- 修改说明：
--   1. 移除 Oracle 专有函数 TO_CLOB()，MySQL 中直接使用字符串字面量
--   2. 将 Oracle q'[...]' 引用语法转换为 MySQL 标准单引号字符串（内部单引号转义为 ''）
--   3. 将 Oracle 字符串连接操作符 || 替换为 MySQL CONCAT() 函数
--   注意：TARGET_RESULT_SOURCE 中嵌入的 SQL 仍为 Oracle 语法（运行于 O32 Oracle 数据库），仅外层 DML 改为 MySQL 兼容


DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-fundasset');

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
      'A8-O32-fundasset',
      '产品资产查询',
      'A8',
      'BEX',
      NULL,
      '/api/queryFundAsset',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
            CONCAT(
            'select * from (SELECT
	/*+ #HINT#66# */
	b.c_fund_type C_FUND_TYPE,
	b.c_invest_direction C_INVEST_DIRECTION,
	round(100 * decode(a.en_fund_value, 0, 0, nvl(f.dtzc, 0) / a.en_fund_value), 4) DTZC_RATIO,
	0 DTZC_TOTAL_RATIO,
	(nvl(ad.en_account_1 + ad.en_account_2 + ad.en_account_n + ad.en_account_o + ad.en_account_5 + ad.en_account_r + ad.en_account_j + ad.en_account_6 + ad.en_account_other, 0)) EN_ACCOUNT_DEPOSIT,
	Nvl(a.en_accumulate_profit, 0) + Nvl(c.En_Today_Profit, 0)  EN_ACCUMULATE_PROFIT,
	nvl(c.EN_NET_GAIN, 0) + Nvl(c.En_Today_Profit_With_Fee, 0) + Nvl(a.EN_NET_GAIN_GQ, 0) EN_ACCUMULATE_PROFIT_WITH_FEE,
	0 EN_AFTER_SECFUT_MARGIN,
	a.en_fund_value EN_ALL_ASSET,
	0 EN_AVG_FUND_VALUE,
	a.en_basic_frozen_balance EN_BASIC_FROZEN_BALANCE,
	nvl(a.en_begin_fund_value, 0) EN_BEGIN_FUND_VALUE,
	a.en_bond_asset EN_BOND_ASSET,
	nvl(absx.abs_asset, 0) EN_BOND_ASSET_ABS,
	0 EN_BOND_ASSET_EXABS,
	nvl(absx.abs_cost, 0) EN_BOND_ABS_INVEST,
	0 EN_BOND_ASSET_EXNCDS,
	0 EN_BOND_FLOAT_PROFIT,
	Nvl(c.en_bond_invest, 0) EN_BOND_INVEST,
	Nvl(c.en_bond_invest_qj, 0) EN_BOND_INVEST_QJ,
	0 EN_BOND_LOST_RATIO,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_Bond_Asset / a.En_Fund_Value) * 100, 4) EN_BOND_RATIO,
	0 EN_BOND_TOTAL_RATIO,
	a.en_buy_balance EN_BUY_BALANCE,
	0 EN_BUY_BALANCE_RATIO,
	nvl(c.en_buy_bond_value, 0) EN_BUY_BOND_VALUE,
	nvl(c.en_buy_fund_value, 0) EN_BUY_FUND_VALUE,
	nvl(c.en_buy_stock_value, 0) EN_BUY_STOCK_VALUE,
	0 EN_CALCULATE,
	nvl(a.en_current_cash, 0) - nvl(a.en_futures_balance, 0) - nvl(a.en_basic_frozen_balance, 0)
     - nvl(a.en_generalhg_deposit, 0) - nvl(a.EN_GOLD_EQUITY, 0) - nvl(a.en_prepay_balance_diff, 0)-nvl(a.en_returnswaps_balance, 0) EN_CASH_ASSET,
	a.en_current_cash - a.en_futures_deposit EN_CASH_NOFUTURES,
	(nvl(a.en_current_cash, 0) - nvl(a.en_futures_balance, 0) - nvl(a.en_basic_frozen_balance, 0)
     - nvl(a.en_generalhg_deposit, 0) - nvl(a.EN_GOLD_EQUITY, 0) - nvl(a.en_prepay_balance_diff, 0)-nvl(a.en_returnswaps_balance, 0)+ nvl(c.en_lyz1y_Asset, 0))-0.05 * a.EN_FUND_VALUE EN_CASH_USABLE,
	a.en_current_cash EN_CURRENT_CASH,
	nvl(a.en_derivatives_asset, 0) EN_DERIVATIVES_ASSET,
	nvl(a.EN_DF_BOND_ASSET, 0) EN_DF_BOND_ASSET,
	a.en_df_bond_asset_total EN_DF_BOND_ASSET_TOTAL,
	nvl(a.EN_DX_BOND_ASSET, 0) EN_DX_BOND_ASSET,
	a.en_dx_bond_asset_total EN_DX_BOND_ASSET_TOTAL,
	c.en_fkzz_value EN_FKZZ_VALUE,
	a.en_fund_asset EN_FUND_ASSET,
	0 EN_FUND_FLOAT_PROFIT,
	Nvl(c.en_fund_invest, 0) EN_FUND_INVEST,
	0 EN_FUND_LOST_RATIO,
	0 EN_FUND_PROFIT_TODAY,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_Fund_Asset / a.En_Fund_Value) * 100, 4) EN_FUND_RATIO,
	nvl(a.en_fund_share, 0) EN_FUND_SHARE,
	a.EN_FUND_TOTAL_VALUE / NULLIF(a.EN_FUND_VALUE, 0) EN_FUND_TOTAL_NET_RATIO,
	0 EN_FUND_TOTAL_RATIO,
	a.en_fund_total_value EN_FUND_TOTAL_VALUE,
	0 EN_FUND_TOTAL_VALUE_DIFF,
	0 EN_FUND_VALUE_YESTERDAY,
	0 EN_FUTURESACCT_ASSET,
	a.en_futures_asset EN_FUTURES_ASSET,
	a.en_futures_balance EN_FUTURES_BALANCE,
	decode((a.en_stock_asset + c.en_gpstock_value + A.EN_WARRANT_ASSET), 0, 0,
(Nvl(f.Ktzc, 0) -Nvl(f.Dtzc, 0)) / (a.en_stock_asset + c.en_gpstock_value + a.EN_WARRANT_ASSET) * 100) EN_FUTURES_DC_RATIO,
	a.en_futures_deposit EN_FUTURES_DEPOSIT,
	0 EN_FUTURES_ENABLE,
	Nvl(c.en_futures_invest, 0) EN_FUTURES_INVEST,
	a.en_futures_prepare EN_FUTURES_PREPARE,
	decode((a.en_stock_asset + f.Dtzc + c.en_gpstock_value +
        A.EN_WARRANT_ASSET),
        0,
        0,
        Nvl(f.Ktzc, 0) /
        (a.en_stock_asset + f.Dtzc + c.en_gpstock_value +
         a.EN_WARRANT_ASSET) * 100) EN_FUTURES_STOCK_RATIO,
	a.EN_GOLD_ASSET EN_GOLD_ASSET,
	decode(a.EN_FUND_VALUE, 0, 0, a.EN_GOLD_ASSET * 100 / a.EN_FUND_VALUE) EN_GOLD_ASSET_RATIO,
	nvl(a.EN_GOLD_EQUITY, 0) EN_GOLD_BALANCE,
	a.EN_GOLD_DEPOSIT EN_GOLD_DEPOSIT,
	a.EN_GOLD_PROFIT EN_GOLD_PROFIT,
	0 EN_GOLD_TOTAL_RATIO,
	nvl(c.en_gptoday_dividend, 0) EN_GPTODAY_DIVIDEND,
	a.en_hg_asset EN_HG_ASSET,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_Hg_Asset / a.En_Fund_Value) * 100, 4) EN_HG_RATIO,
	0 EN_HG_TOTAL_RATIO,
	0 EN_INSTRUSABLE_T0_RATIO,
	0 EN_INSTRUSABLE_T1_RATIO,
	nvl(a.en_interest_balance, 0) EN_INTEREST_BALANCE,
	0 EN_INVESTSET,
	CASE
		WHEN instr('','' || (SELECT a.vc_value FROM tsysparameter a WHERE a.l_serial_no = 20701) || '','' , '','' || a.l_fund_id || '','') > 0
		OR instr('','' || (SELECT a.vc_value FROM tsysparameter a WHERE a.l_serial_no = 20701) || '','' , '',-1,'') > 0 THEN nvl(c.en_stock_invest, 0)
		ELSE nvl(c.en_stock_invest, 0) - nvl(c.en_total_dividend, 0)
	END EN_INVEST_DIVIDEND,
	0 EN_JJ_AND_GP_DIV_JZ,
	nvl(thg.EN_JYS_RQHGBALANCE, 0) EN_JYS_RQHGBALANCE,
	nvl(thg.EN_JYS_RZHGBALANCE, 0) EN_JYS_RZHGBALANCE,
	c.en_kzz_value EN_KZZ_VALUE,
	nvl((SELECT EN_bond_ASSET
       FROM thismidfundasset v, tsysteminfo tsys
      WHERE v.l_fund_id = a.l_fund_id
        AND v.l_date = tsys.l_lastinit_date), 0) EN_LASTDAY_BOND_ASSET,
	nvl((SELECT EN_FUND_ASSET
       FROM thismidfundasset v, tsysteminfo tsys
      WHERE v.l_fund_id = a.l_fund_id
        AND v.l_date = tsys.l_lastinit_date), 0) EN_LASTDAY_FUND_ASSET,
	nvl((SELECT EN_STOCK_ASSET
       FROM thismidfundasset v, tsysteminfo tsys
      WHERE v.l_fund_id = a.l_fund_id
        AND v.l_date = tsys.l_lastinit_date), 0) EN_LASTDAY_STOCK_ASSET,
	a.en_nav_yesterday EN_LAST_PER_VALUE,
	0 EN_NAV_RATIO,
	0 EN_NET_BUY,
	0 EN_NONCASH_ASSET_NAV,
	0 EN_NONCASH_ASSET_TOTAL,
	nvl(a.en_option_asset, 0) EN_OPTION_ASSET,
	0 EN_OPTION_FLOAT_PROFIT,
	Nvl(c.en_option_invest, 0) EN_OPTION_INVEST,
	Nvl(c.en_option_invest_ds, 0) EN_OPTION_INVEST_DS,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_option_Asset / a.En_Fund_Value) * 100, 4) EN_OPTION_RATIO,
	0 EN_OPTION_TOTAL_RATIO,
	a.en_other_asset EN_OTHER_ASSET,
	nvl(a.en_other_expense, 0) EN_OTHER_EXPENSE,
	0 EN_OTHER_FLOAT_PROFIT,
	Nvl(c.en_other_invest, 0) EN_OTHER_INVEST,
	0 EN_OTHER_LOST_RATIO,
	nvl(a.en_other_profit, 0) EN_OTHER_PROFIT,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_Other_Asset / a.En_Fund_Value) * 100, 4) EN_OTHER_RATIO,
	0 EN_OTHER_TOTAL_RATIO,
	0 EN_PAY_SEC_ASSET,
	a.en_nav EN_PER_VALUE,
	a.en_prebuy_balance EN_PREBUY_BALANCE,
	nvl(a.en_prepay_balance_diff, 0) EN_PREPAY_BALANCE_DIFF,
	a.en_presale_balance EN_PRESALE_BALANCE,
	nvl(a.EN_REC_SEC_ASSET, 0) EN_REC_SEC_ASSET,
	CASE
		WHEN a.en_stock_asset = 0 THEN 0
		ELSE round(nvl(c.en_repay_value, 0) / a.en_stock_asset, 4)
	END EN_REPAY_YEAR,
	a.en_sale_balance EN_SALE_BALANCE,
	nvl(c.en_sale_bond_value, 0) EN_SALE_BOND_VALUE,
	nvl(c.en_sale_fund_value, 0) EN_SALE_FUND_VALUE,
	nvl(c.en_sale_stock_value, 0) EN_SALE_STOCK_VALUE,
	a.en_stock_asset EN_STOCK_ASSET,
	0 EN_STOCK_FLOAT_PROFIT,
	Nvl(c.en_stock_invest, 0) EN_STOCK_INVEST,
	0 EN_STOCK_LOST_RATIO,
	0 EN_STOCK_NET_BUY,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_Stock_Asset / a.En_Fund_Value) * 100, 4) EN_STOCK_RATIO,
	0 EN_STOCK_TOTAL_RATIO,
	0 EN_T0_INSTR_USABLE_CASH,
	0 EN_T0_USABLE_CASH,
	0 EN_T0_USABLE_CASH_WITHOUT_T1,
	0 EN_T1_INSTR_USABLE_CASH,
	0 EN_T1_USABLE_CASH,
	0 EN_T2_INSTR_USABLE_CASH,
	0 EN_T2_INSTR_USABLE_CASH_O,
	0 EN_T2_USABLE_CASH,
	0 EN_T2_USABLE_CASH_O,
	nvl(f.EN_TODAY_PROFIT, 0) EN_TODAY_PROFIT,
	0 EN_TOTAL_BOND_PROFIT,
	0 EN_TOTAL_BOND_RATIO,
	0 EN_TOTAL_FUND_PROFIT,
	a.en_total_nav + a.EN_NAV-a.EN_NAV_YESTERDAY + nvl(a.EN_UNIT_DIVIDENDS, 0) EN_TOTAL_NAV,
	0 EN_TOTAL_STOCK_PROFIT,
	0 EN_TOTAL_STOCK_RATIO,
	(a.en_fund_total_value + decode(sign(ad.en_account_1), -1, abs(ad.en_account_1), 0) +
    decode(sign(ad.en_account_2), -1, abs(ad.en_account_2), 0)+ decode(sign(ad.en_account_n), -1, abs(ad.en_account_n), 0) +
    decode(sign(ad.en_account_o), -1, abs(ad.en_account_o), 0)+ decode(sign(ad.en_account_5), -1, abs(ad.en_account_5), 0) +
    decode(sign(ad.en_account_r), -1, abs(ad.en_account_r), 0)+ decode(sign(ad.en_account_j), -1, abs(ad.en_account_j), 0)+
    decode(sign(ad.en_account_6), -1, abs(ad.en_account_6), 0)+ decode(sign(ad.en_account_other), -1, abs(ad.en_account_other), 0)) EN_TOTAL_VALUEYF,
	0 EN_TURN_PROFIT,
	nvl(a.EN_UNIT_DIVIDENDS, 0) EN_UNIT_DIVIDENDS,
	0 EN_USABLE_BALANCE,
	0 EN_USABLE_T0_RATIO,
	0 EN_USABLE_T1_RATIO,
	a.en_stock_asset + a.en_bond_asset + a.en_fund_asset + a.en_warrant_asset + a.en_hg_asset + a.en_other_asset EN_VALUE_WITHOUTFUTURE,
	a.en_warrant_asset EN_WARRANT_ASSET,
	0 EN_WARRANT_FLOAT_PROFIT,
	Nvl(c.en_warrant_invest, 0) EN_WARRANT_INVEST,
	0 EN_WARRANT_LOST_RATIO,
	Round(decode(a.En_Fund_Value, 0, 0, a.En_Warrant_Asset / a.En_Fund_Value) * 100, 4) EN_WARRANT_RATIO,
	nvl(thg.EN_XYCJ_CCBALANCE, 0) EN_XYCJ_CCBALANCE,
	nvl(thg.EN_XYCJ_CRBALANCE, 0) EN_XYCJ_CRBALANCE,
	(a.en_current_cash - a.EN_FUTURES_BALANCE - a.EN_BASIC_FROZEN_BALANCE - nvl(a.en_generalhg_deposit, 0)- nvl(a.EN_GOLD_EQUITY, 0) - nvl(a.en_prepay_balance_diff, 0)-nvl(a.en_returnswaps_balance, 0)- (nvl(ad.en_account_1 + ad.en_account_2 + ad.en_account_n + ad.en_account_o + ad.en_account_5 + ad.en_account_r + ad.en_account_j + ad.en_account_6 + ad.en_account_other, 0))-nvl(tp.en_true_advance_balance, 0)) EN_YH_CASH,
	nvl(thg.EN_YH_RQHGBALANCE, 0) EN_YH_RQHGBALANCE,
	nvl(thg.EN_YH_RZHGBALANCE, 0) EN_YH_RZHGBALANCE,
	0 EN_ZONGTI_PROFIT,
	round(100 * decode(a.en_fund_value, 0, 0, nvl(f.ktzc2, 0) / a.en_fund_value), 4) KTZC_RATIO,
	0 KTZC_TOTAL_RATIO,
	decode(a.EN_FUND_VALUE , 0, 0,(nvl(a.en_current_cash, 0) - nvl(a.en_futures_balance, 0) - nvl(a.en_basic_frozen_balance, 0)
    - nvl(a.en_generalhg_deposit, 0) - nvl(a.EN_GOLD_EQUITY, 0) - nvl(a.en_prepay_balance_diff, 0)-nvl(a.en_returnswaps_balance, 0)+ nvl(c.en_lyz1y_Asset, 0))* 100 / a.EN_FUND_VALUE) L_CASH_ASSET_RATIO,
	a.l_date L_DATE,
	a.l_fund_id L_FUND_ID,
	nvl(b.l_net_price_digits, 4) L_NET_PRICE_DIGITS,
	nvl(om.wxbf, 0) + nvl(er.wsbf, 0) + nvl(ul.hiswsbf, 0) SGASSET,
	0 T0_INSTR_USABLE_CASHBANK,
	0 T0_INSTR_USABLE_CASHEXCHANGE,
	0 T0_USABLE_CASHBANK,
	0 T0_USABLE_CASHEXCHANGE,
	0 T1_INSTR_USABLE_CASHBANK,
	0 T1_INSTR_USABLE_CASHEXCHANGE,
	0 T1_USABLE_CASHBANK,
	0 T1_USABLE_CASHEXCHANGE,
	b.vc_currency_no VC_CURRENCY_NO_BB,
	e.vc_bank_name VC_CUSTODIAN_NAME,
	nvl(d.vc_finance_name, ''0'') VC_FINANCE_NAME,
	b.vc_fund_code VC_FUND_CODE,
	'' '' VC_FUND_MANAGERS,
	b.vc_fund_name VC_FUND_NAME,
	'' '' VC_GROUPTYPE_NAME,
	'' '' VC_GROUP_NAME,
	a.l_date || a.l_fund_id VC_KEY,
	b.vc_remarks VC_REMARKS
FROM
	VFUNDASSET a ,
	TFUNDINFO b,
	tbankinfo e,
	(
	SELECT
		''0'' vc_finance_name,
		0 l_layer_id ,
		0 l_date
	FROM
		dual) d,
	(
	SELECT
		a.l_date,
		a.l_fund_id,
		sum(CASE
                     WHEN b.c_stock_type IN (''a'', ''k'') THEN
                      a.en_balance
                     ELSE
                      0
                   END) wxbf
	FROM
		toutconfirm a,
		tstockinfo b
	WHERE
		a.c_status = ''1''
		AND a.c_deal_status = ''1''
		AND a.c_busin_pro_type = ''1''
		AND a.c_busin_class = ''C''
		AND a.l_busin_flag IN (''41501'', ''73171'')
			AND a.vc_inter_code = b.vc_inter_code
		GROUP BY
			a.l_date,
			a.l_fund_id) om,
	(
	SELECT
		a.l_date,
		a.l_fund_id,
		sum(CASE
               WHEN b.c_stock_type IN (''a'', ''k'') THEN
                (a.l_entrust_amount - a.l_cancel_amount) * a.en_entrust_price
               ELSE
                0
             END) wsbf
	FROM
		tentrusts a,
		tstockinfo b
	WHERE
		a.c_entrust_status IN
               (''1'', ''2'', ''3'', ''4'', ''6'', ''7'', ''8'', ''a'')
			AND a.c_entrust_direction = ''C''
			AND a.vc_inter_code = b.vc_inter_code
			AND NOT EXISTS( SELECT 1
             FROM tuncompletelog tu
            WHERE tu.c_deal_flag = ''2''
              AND tu.l_busin_flag IN (''41501'', ''73171'')
              AND tu.vc_inter_code = a.vc_inter_code
              AND tu.l_basecombi_id = a.l_basecombi_id
              AND tu.vc_stockholder_id = a.vc_stockholder_id
              AND tu.c_invest_type = a.c_invest_type)
		GROUP BY
			a.l_date,
			a.l_fund_id) er,
	(
	SELECT
		a.l_fund_id,
		sum(CASE
                     WHEN b.c_stock_type IN (''a'', ''k'') THEN
                      a.en_banlance
                     ELSE
                      0
                   END) hiswsbf
	FROM
		tuncompletelog a,
		tstockinfo b
	WHERE
		a.c_deal_flag = ''2''
		AND a.l_busin_flag IN (''41501'', ''73171'')
			AND a.vc_inter_code = b.vc_inter_code
		GROUP BY
			a.l_fund_id) ul,
	(
	SELECT
		a.l_fund_id,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''1'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_1,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''2'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_2,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''n'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_n,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''o'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_o,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''5'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_5,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''r'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_r,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''j'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_j,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''6'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_6,
		sum(sf_account_deposit(a.l_fund_id, -1, 1, a.l_date, a.vc_currency_no, ''0'', ''!'', 99991231, ''0'') *
    nvl(c.en_mid_price / decode(c.l_unit_amount, 0, 1, c.l_unit_amount), 1)) en_account_other
	FROM
		TFUNDASSET a,
		tfundinfo b,
		tcurrencyrate c
	WHERE
		a.l_fund_id = b.l_fund_id
		AND a.l_date = c.l_date
		AND a.vc_currency_no = c.vc_currency_source
		AND b.vc_currency_no = c.vc_currency_target
		AND ((b.l_set_no = c.l_set_no
			AND
           c.vc_currency_source NOT IN (''HK1'', ''HK2''))
			OR
          (b.l_ggt_set_no = c.l_set_no
				AND
           c.vc_currency_source IN (''HK1'', ''HK2'')))
			AND b.c_fund_status NOT IN (''4'', ''5'', ''6'')
				AND EXISTS( SELECT 1 FROM topfundright WHERE Topfundright.l_Fund_Id = a.l_Fund_Id AND Topfundright.c_Layer = ''1'' AND Topfundright.l_Operator_No = 1000 AND Instr(Topfundright.Vc_Rights, ''1'') > 0 )
			GROUP BY
				a.l_fund_id) ad,
	(WITH v_unitstock AS (
	SELECT
		t1.l_Fund_Id,
		t1.c_Market_No,
		t1.l_Date,
		t1.c_Invest_Type,
		t1.l_basecombi_id,
		t1.l_Current_Amount,
		t1.Vc_Inter_Code,
		CASE
			WHEN t1.c_market_no = ''1'' THEN substr(t1.vc_inter_code, 0, 6)|| ''SS''
			WHEN t1.c_market_no = ''2'' THEN substr(t1.vc_inter_code, 0, 6)|| ''SZ''
			WHEN t1.c_market_no = ''6'' THEN substr(t1.vc_inter_code, 0, 6)|| ''CW''
			ELSE substr(t1.vc_inter_code, 0, 6)|| ''YH''
		END new_inter_code ,
		t1.c_position_flag,
		t1.VC_STOCKHOLDER_ID,
		t1.VC_BIND_SEAT
	FROM
		tunitstock t1,
		tcombi tc
	WHERE
		(t1.Vc_Inter_Code LIKE ''%RQ''
			OR t1.vc_inter_code LIKE ''%CC''
			OR t1.Vc_Inter_Code LIKE ''%RZ''
			OR t1.vc_inter_code LIKE ''%CR'')
		AND t1.Vc_Inter_Code NOT LIKE ''std%''
		AND t1.l_basecombi_id = tc.l_combi_id
		AND EXISTS( SELECT 1 FROM topfundright WHERE Topfundright.l_Fund_Id = tc.l_Fund_Id AND Topfundright.c_Layer = ''1'' AND Topfundright.l_Operator_No = 1000 AND Instr(Topfundright.Vc_Rights, ''1'') > 0 )
			AND t1.C_POSITION_FLAG NOT IN (''5'', ''6'', ''7'', ''c'', ''d'') ) , v_rz AS (
	SELECT
		a.l_Fund_Id ,
		''5'' c_Entrust_Direction,
		a.c_Market_No,
		a.l_Date,
		a.c_Invest_Type,
		a.l_basecombi_id,
		a.l_Current_Amount,
		a.new_inter_code,
		a.c_position_flag,
		a.VC_STOCKHOLDER_ID,
		a.VC_BIND_SEAT,
		b.c_Stock_Type,
		1 en_Currency_Rate,
		Sf_Avg_Price_new(a.l_Fund_Id, b.Vc_Asset_Relative_Code, a.c_Invest_Type, a.l_Date, c.c_value_class, ''1'', c.c_out_bond_type, 0, a.l_basecombi_id, ''1'', c.l_business_date, c.c_invest_direction, c.c_long_stop_type, c.c_etf_value_type, c.c_accountant_type, c.c_bond_stop_type, c.c_calculate_type, c.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, c.c_exchange_abs_type, c.c_bank_abs_type, c.c_exchange_net_type, 0, b.vc_reference_fa_code, a.C_POSITION_FLAG, c.c_inactive_type, b.c_trade_active, c.c_zq_gzms, c.c_yhjzq_price_source, c.c_jyszq_price_source , 1, '''' , c.C_JYSSMZ_VALUE_TYPE , c.C_GZXYZR_VALUE_TYPE, c.l_valuemodel_id, b.en_zzd_price, b.en_zzd_price2, b.en_zz_price, b.en_zz_price2, ''-2'', ''5'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', c.c_bankbond_gz_decimal, c.l_sjsgzj_ws, c.l_shzqgzj_ws, c.l_sjskzzgzj_wz, c.c_jysqjjyzq_value_mode, c.l_shsmz_ws, c.l_shkzzgzj_ws, c.c_yxg_price_source, c.c_resaccount_type, c.c_auprice_value_type, c.c_shau_value_type, c.c_tax_type, ''-2'', ''-2'') en_Avg_Price_new
	FROM
		v_unitstock a,
		Tstockinfo b,
		Tfundinfo c
	WHERE
		a.l_Fund_Id = c.l_Fund_Id
		AND a.new_inter_code = b.vc_inter_code
		AND (a.Vc_Inter_Code LIKE ''%RZ''
			OR a.vc_inter_code LIKE ''%CR'') ),
	V_RQ AS (
	SELECT
		a.l_Fund_Id ,
		''6'' c_Entrust_Direction,
		a.c_Market_No,
		a.l_Date,
		a.c_Invest_Type,
		a.l_basecombi_id,
		a.l_Current_Amount,
		a.new_inter_code,
		a.c_position_flag,
		a.VC_STOCKHOLDER_ID,
		a.VC_BIND_SEAT,
		b.c_Stock_Type,
		1 en_Currency_Rate,
		Sf_Avg_Price_new(a.l_Fund_Id, b.Vc_Asset_Relative_Code, a.c_Invest_Type, a.l_Date, c.c_value_class, ''1'', c.c_out_bond_type, 0, a.l_basecombi_id, ''1'', c.l_business_date, c.c_invest_direction, c.c_long_stop_type, c.c_etf_value_type, c.c_accountant_type, c.c_bond_stop_type, c.c_calculate_type, c.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, c.c_exchange_abs_type, c.c_bank_abs_type, c.c_exchange_net_type, 0, b.vc_reference_fa_code, a.C_POSITION_FLAG, c.c_inactive_type, b.c_trade_active, c.c_zq_gzms, c.c_yhjzq_price_source, c.c_jyszq_price_source, 1, '''' , c.C_JYSSMZ_VALUE_TYPE , c.C_GZXYZR_VALUE_TYPE, c.l_valuemodel_id, b.en_zzd_price, b.en_zzd_price2, b.en_zz_price, b.en_zz_price2, ''-2'', ''6'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', c.c_bankbond_gz_decimal, c.l_sjsgzj_ws, c.l_shzqgzj_ws, c.l_sjskzzgzj_wz, c.c_jysqjjyzq_value_mode, c.l_shsmz_ws, c.l_shkzzgzj_ws, c.c_yxg_price_source, c.c_resaccount_type, c.c_auprice_value_type, c.c_shau_value_type, c.c_tax_type, ''-2'', ''-2'') en_Avg_Price_new
	FROM
		v_unitstock a,
		Tstockinfo b,
		Tfundinfo c
	WHERE
		a.l_Fund_Id = c.l_Fund_Id
		AND a.new_inter_code = b.vc_inter_code
		AND (a.Vc_Inter_Code LIKE ''%RQ''
			OR a.vc_inter_code LIKE ''%CC'') )
	SELECT
		a.l_Fund_Id ,
		a.l_date,
		sum(CASE WHEN a.c_Entrust_Direction = ''5'' THEN En_Balance ELSE 0 END) EN_JYS_RZHGBALANCE,
		sum(CASE WHEN a.c_Entrust_Direction = ''5'' THEN En_Balance_Yh ELSE 0 END) EN_YH_RZHGBALANCE,
		sum(CASE WHEN a.c_Entrust_Direction = ''5'' THEN en_balance_xycj ELSE 0 END) EN_XYCJ_CRBALANCE,
		sum(CASE WHEN a.c_Entrust_Direction = ''6'' THEN En_Balance ELSE 0 END) EN_JYS_RQHGBALANCE,
		sum(CASE WHEN a.c_Entrust_Direction = ''6'' THEN En_Balance_Yh ELSE 0 END) EN_YH_RQHGBALANCE,
		sum(CASE WHEN a.c_Entrust_Direction = ''6'' THEN en_balance_xycj ELSE 0 END) EN_XYCJ_CCBALANCE
	FROM
		(
		SELECT
			a.l_Fund_Id,
			a.c_Entrust_Direction,
			a.l_date,
			Sum(CASE WHEN a.c_Market_No <> ''5'' AND a.c_Stock_Type <> ''z'' THEN a.l_Current_Amount * a.en_Currency_Rate * a.en_Avg_Price_new ELSE 0 END) En_Balance,
			Sum(CASE WHEN a.c_Market_No = ''5'' AND a.c_Stock_Type <> ''z'' THEN a.l_Current_Amount * a.en_Currency_Rate * a.en_Avg_Price_new ELSE 0 END) En_Balance_Yh,
			Sum((CASE WHEN a.c_Market_No = ''5'' AND a.c_Stock_Type = ''z'' THEN a.l_Current_Amount * a.en_Avg_Price_new ELSE 0 END) * a.en_Currency_Rate) en_balance_xycj
		FROM
			v_rz a
		GROUP BY
			a.l_Fund_Id,
			a.c_Entrust_Direction,
			a.l_date
	UNION ALL
		SELECT
			a.l_Fund_Id,
			a.c_Entrust_Direction,
			a.l_date,
			Sum(CASE WHEN a.c_Market_No <> ''5'' AND a.c_Stock_Type <> ''z'' THEN a.l_Current_Amount * a.en_Currency_Rate * a.en_Avg_Price_new ELSE 0 END) En_Balance,
			Sum(CASE WHEN a.c_Market_No = ''5'' AND a.c_Stock_Type <> ''z'' THEN a.l_Current_Amount * a.en_Currency_Rate * a.en_Avg_Price_new ELSE 0 END) En_Balance_Yh,
			Sum((CASE WHEN a.c_Market_No = ''5'' AND a.c_Stock_Type = ''z'' THEN a.l_Current_Amount * a.en_Avg_Price_new ELSE 0 END) * a.en_Currency_Rate) en_balance_xycj
		FROM
			v_rq a
		GROUP BY
			a.l_Fund_Id,
			a.c_Entrust_Direction,
			a.l_date )a
	GROUP BY
		a.l_Fund_Id ,
		a.l_date ) thg,
	(
	SELECT
		a.l_date,
		a.l_min_fund_id l_fund_id,
		sum(en_true_advance_balance) en_true_advance_balance
	FROM
		tmidnetyfcaptialtemp a,
		tfundinfo b
	WHERE
		a.l_min_fund_id = b.l_fund_id
		AND b.c_fund_status NOT IN (''4'', ''5'', ''6'')
			AND EXISTS( SELECT 1 FROM topfundright WHERE Topfundright.l_Fund_Id = b.l_Fund_Id AND Topfundright.c_Layer = ''1'' AND Topfundright.l_Operator_No = 1000 AND Instr(Topfundright.Vc_Rights, ''1'') > 0 )
		GROUP BY
			a.l_date,
			a.l_min_fund_id) tp,
	(
	SELECT
		a.l_date,
		a.l_fund_id ,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''3'' THEN
                    a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee -
                    a.l_sale_amount * (CASE
                      WHEN a.l_current_amount + a.l_sale_amount = 0 THEN
                       0
                      ELSE
                       (a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) /
                       (a.l_current_amount + a.l_sale_amount)
                    END)
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_BOND_INVEST,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''7'' THEN
                    a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee -
                    a.l_sale_amount * (CASE
                      WHEN a.l_current_amount + a.l_sale_amount = 0 THEN
                       0
                      ELSE
                       (a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) /
                       (a.l_current_amount + a.l_sale_amount)
                    END)
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_WARRANT_INVEST,
		sum(CASE
               WHEN b.c_asset_class = ''2'' THEN
                nvl(c.en_today_dividend + c.en_total_dividend, 0)
               ELSE
                0
             END) EN_TOTAL_DIVIDEND,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''8'' THEN
                    a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee -
                    a.l_sale_amount * (CASE
                      WHEN a.l_current_amount + a.l_sale_amount = 0 THEN
                       0
                      ELSE
                       (a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) /
                       (a.l_current_amount + a.l_sale_amount)
                    END)
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_OTHER_INVEST,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''9'' THEN
                    a.en_current_cost
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_FUTURES_INVEST,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''2'' THEN
                    a.en_sale_balance
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_SALE_STOCK_VALUE,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''2'' THEN
                    a.en_buy_balance
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_BUY_STOCK_VALUE,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''3'' THEN
                    a.en_sale_balance
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_SALE_BOND_VALUE,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''3'' THEN
                    a.en_buy_balance
                   ELSE
                    0
                 END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_BUY_BOND_VALUE,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''4'' THEN
                    a.en_buy_balance
                   ELSE
                    0
END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_BUY_FUND_VALUE,
		Sum((CASE WHEN b.c_stock_type IN (''3'', ''T'', ''D'', ''6'')
	 AND (to_date(h.l_end_date, ''yyyymmdd'') <= add_months(to_date(a.l_date, ''yyyymmdd''), 12)) THEN a.l_current_amount *
	 sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') ELSE 0 END)* Sf_Currency_Rate_Gz(a.l_date, b.vc_trade_currency_no, d.vc_currency_no, d.l_fund_id, d.l_set_no)) EN_LYZ1Y_ASSET,
		Sum((CASE WHEN b.c_stock_type IN (''5'') AND b.c_asset_class = ''3'' THEN
     ((a.l_current_amount - nvl(c.l_uncirculated_amount, 0) - nvl(c.l_yjuncirculated_amount, 0)) *
     sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') )ELSE 0 END )* Sf_Currency_Rate_Gz(a.l_date, b.vc_trade_currency_no, d.vc_currency_no,
     d.l_fund_id, d.l_set_no)) EN_KZZ_VALUE,
		Sum((CASE WHEN b.c_stock_type NOT IN (''5'') AND b.c_asset_class = ''3'' THEN
     ((a.l_current_amount - nvl(c.l_uncirculated_amount, 0) - nvl(c.l_yjuncirculated_amount, 0)) *
     sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') )ELSE 0 END )* Sf_Currency_Rate_Gz(a.l_date, b.vc_trade_currency_no, d.vc_currency_no,
     d.l_fund_id, d.l_set_no)) EN_FKZZ_VALUE,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''4'' THEN
                    a.en_sale_balance
                   ELSE
                    0
END) * nvl(tc.en_mid_price /
                            decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount),
                            1)),
             0) EN_SALE_FUND_VALUE,
		nvl(sum(((CASE WHEN b.c_asset_class = ''3'' THEN a.en_untransfered_invest +
     a.en_buy_balance + a.en_buy_fee - a.l_sale_amount * (CASE WHEN a.l_current_amount + a.l_sale_amount = 0 THEN 0 ELSE
     (a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) /(a.l_current_amount + a.l_sale_amount) END) ELSE 0 END)+(CASE
     WHEN (a.l_current_amount + a.l_sale_amount = 0) THEN 0 ELSE (a.en_interest_invest + a.L_BUY_AMOUNT * nvl(h.EN_TODAY_INTEREST *
     (1 - (SELECT nvl(tbex.en_interest_tax, nvl(k.en_interest_tax, 0.00)) FROM (SELECT * FROM TBONDDETAILPROPERTY k1 ORDER BY k1.c_market_no DESC) k , TBONDDETAILPROPERTYEX tbex
     WHERE k.l_date = b.l_date AND k.c_stock_type = b.c_stock_type AND k.c_tax_type = d.c_tax_type AND (k.c_market_no = b.c_market_no OR
     k.c_market_no = ''0'') AND k.l_serial_no = tbex.l_serial_no(+) AND b.c_stock_fee_type = tbex.c_stock_fee_type(+) AND rownum = 1)), 0.00)) * a.l_current_amount / (a.l_current_amount + a.l_sale_amount) END)) *
     nvl(tc.en_mid_price / decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount), 1)), 0) EN_BOND_INVEST_QJ,
		sum((CASE WHEN b.c_asset_class = ''2'' THEN nvl(c.en_today_dividend, 0) ELSE 0 END)) EN_GPTODAY_DIVIDEND,
		nvl(sum(CASE WHEN nvl(tsus.l_Current_Amount, a.l_Current_Amount)= 0 THEN 0 WHEN b.c_asset_class = ''4'' THEN
     nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee, a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) -
     nvl(tsus.l_sale_amount, a.l_sale_amount) * (CASE WHEN nvl(tsus.l_current_amount + tsus.l_sale_amount, a.l_current_amount + a.l_sale_amount)-
     decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))= 0
     THEN 0 ELSE nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee, a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee-nvl(a.en_res_untransfered_invest, 0)) /
     (nvl(tsus.l_current_amount + tsus.l_sale_amount, a.l_current_amount + a.l_sale_amount)-
   decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) END) ELSE 0 END), 0) EN_FUND_INVEST,
		nvl(sum(CASE WHEN b.c_asset_class = ''2'' AND nvl(tsus.l_Current_Amount, a.l_Current_Amount)<> 0 THEN
     nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee, a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) -
     nvl(tsus.l_sale_amount, a.l_sale_amount) * (CASE WHEN nvl(tsus.l_current_amount + tsus.l_sale_amount, a.l_current_amount + a.l_sale_amount)-
     decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))= 0
     THEN 0 ELSE nvl(tsus.en_untransfered_invest + tsus.en_buy_balance + tsus.en_buy_fee, a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee-nvl(a.en_res_untransfered_invest, 0)) /
     (nvl(tsus.l_current_amount + tsus.l_sale_amount, a.l_current_amount + a.l_sale_amount)-
   decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) END) ELSE 0 END), 0) EN_STOCK_INVEST,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''a'' AND b.c_market_no = ''9'' AND ''0'' = ''1'' THEN
                         a.en_current_cost WHEN b.c_asset_class = ''a'' THEN
                    a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee -
                    a.l_sale_amount * (CASE
                      WHEN a.l_current_amount + a.l_sale_amount = 0 THEN
                       0
                      ELSE
                       (a.en_untransfered_invest + a.en_buy_balance + a.en_buy_fee) /
                       (a.l_current_amount + a.l_sale_amount)
                    END)
                   ELSE
                    0
                 END)),
             0) EN_OPTION_INVEST,
		nvl(sum((CASE
                   WHEN b.c_asset_class = ''a'' AND b.c_market_no = ''9'' THEN a.en_current_cost
                   ELSE 0 END)),
             0) EN_OPTION_INVEST_DS,
		nvl(sum(CASE WHEN b.c_asset_class = ''2'' THEN b.en_last_price * a.l_current_amount * b.en_repay_year * nvl(tc.en_mid_price / decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount), 1) ELSE 0 END), 0) EN_REPAY_VALUE,
		Sum(nvl(tsus.en_net_gain, nvl(a.en_net_gain, 0)* nvl(tc.en_mid_price / decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount), 1))) EN_NET_GAIN,
		Sum(CASE
               WHEN (b.c_stock_type IN (''8'', ''9'') OR b.c_asset_class = ''5'') THEN
                0
               WHEN (b.C_ASSET_CLASS = ''9'') OR (b.C_ASSET_CLASS = ''a'' AND b.c_market_no = ''9'' AND ''0'' = ''1'') THEN
                nvl(a.En_Today_Profit, 0)
               ELSE
                (CASE
                  WHEN nvl(tsus.l_Sale_Amount, a.l_Sale_Amount) = 0 THEN
                   0
                  ELSE
                   (nvl(tsus.En_Sale_Balance - tsus.En_Sale_Fee, a.En_Sale_Balance - a.En_Sale_Fee))*(CASE WHEN b.vc_trade_currency_no IN(''HK1'', ''HK2'') THEN 1 ELSE nvl(tc.en_mid_price / decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount), 1) END ) -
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
       END) END)  
                END)
             END ) EN_TODAY_PROFIT,
		Sum(CASE
               WHEN (b.c_stock_type IN (''8'', ''9'') OR b.c_asset_class = ''5'') THEN
                0
               WHEN (b.C_ASSET_CLASS = ''9'')OR (b.C_ASSET_CLASS = ''a'' AND b.c_market_no = ''9'' AND ''0'' = ''1'') THEN
                nvl(a.En_Today_Profit, 0) -
                (Nvl(a.En_Real_Buy_Fee, 0) + Nvl(a.En_Real_Sale_Fee, 0))
               ELSE
                (CASE
                  WHEN nvl(tsus.l_Sale_Amount, a.l_Sale_Amount) = 0 THEN
                   0
                  ELSE
                   (nvl(tsus.En_Sale_Balance, a.En_Sale_Balance) - nvl(tsus.En_Real_Sale_Fee , nvl(a.En_Real_Sale_Fee, 0)))*
                   (CASE WHEN b.vc_trade_currency_no IN(''HK1'', ''HK2'') THEN 1 ELSE nvl(tc.en_mid_price / decode(tc.l_unit_amount, 0, 1, tc.l_unit_amount), 1) END ) - nvl(tsus.l_Sale_Amount, a.l_Sale_Amount)*( ( CASE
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
       END) END) )
                END)
             END ) EN_TODAY_PROFIT_WITH_FEE,
		Sum(CASE
               WHEN ((sf_is_includeachar(b.VC_MIXED_TYPE, ''8'') = 1) OR
                    (sf_is_includeachar(b.VC_MIXED_TYPE, ''C'') = 1) OR
                    (sf_is_includeachar(b.VC_MIXED_TYPE, ''B'') = 1) OR
                    (sf_is_includeachar(b.VC_MIXED_TYPE, ''K'') = 1)) AND (sf_is_includeachar(b.VC_MIXED_TYPE, ''2'') = 0) THEN
     ((a.l_current_amount-decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, a.l_basecombi_id, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') +
   (CASE WHEN decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0)))) <> 0
   THEN (decode(b.c_Asset_Class, ''3'', 0, decode(a.c_position_flag, ''8'',(nvl(a.l_stgplc_frozen_amount, 0)-nvl(a.l_stgplc_temp_frozen_amount, 0)),(nvl(a.l_restricted_amount, 0)+ nvl(a.l_stgplc_temp_frozen_amount, 0)-nvl(a.l_stgplc_frozen_amount, 0))))) * sf_get_discount_price(a.l_date, d.l_business_date, a.l_fund_id, a.l_basecombi_id, a.vc_inter_code, d.c_value_class, d.c_long_stop_type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, d.c_inactive_type, b.c_trade_active, a.en_discount_ratio, ''-2'') ELSE 0 END))*
     sf_Currency_Rate_GZ(a.l_Date, b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No)
     ELSE 0 END) EN_GPSTOCK_VALUE
	FROM
		TUNITSTOCK a,
		tstockinfo b,
		tfundinfo d,
		TSPECSTOCK c,
		TBONDPROPERTY h,
		toptionproperty o,
		TFUTURESINFO tf,
		tsettleunitstock tsus,
		tcurrencyrate tc
	WHERE
		1 = 1
		AND a.vc_inter_code = b.vc_inter_code
		AND a.l_fund_id = d.l_fund_id
		AND a.L_UNIT_ID = c.l_unit_id(+)
		AND a.vc_inter_code = h.vc_inter_code(+)
		AND a.vc_inter_code = o.vc_inter_code(+)
		AND a.vc_inter_code = tf.vc_inter_code(+)
		AND a.VC_INTER_CODE = TSUS.VC_INTER_CODE(+)
		AND a.L_BASECOMBI_ID = TSUS.L_BASECOMBI_ID(+)
		AND a.VC_STOCKHOLDER_ID = TSUS.VC_STOCKHOLDER_ID(+)
		AND a.VC_BIND_SEAT = TSUS.VC_BIND_SEAT(+)
		AND a.C_INVEST_TYPE = TSUS.C_INVEST_TYPE(+)
		AND a.C_POSITION_FLAG = TSUS.C_POSITION_FLAG(+)
		AND b.l_date = tc.l_date
		AND b.vc_trade_currency_no = tc.vc_currency_source
		AND d.vc_currency_no = tc.vc_currency_target
		AND ((d.l_set_no = tc.l_set_no
			AND
           tc.vc_currency_source NOT IN (''HK1'', ''HK2''))
			OR (d.l_ggt_set_no = tc.l_set_no
				AND tc.vc_currency_source IN (''HK1'', ''HK2'')))
			AND d.c_fund_status NOT IN (''4'', ''5'', ''6'')
				AND EXISTS( SELECT 1 FROM topfundright WHERE Topfundright.l_Fund_Id = a.l_Fund_Id AND Topfundright.c_Layer = ''1'' AND Topfundright.l_Operator_No = 1000 AND Instr(Topfundright.Vc_Rights, ''1'') > 0 )
					AND a.C_POSITION_FLAG NOT IN (''5'', ''6'', ''7'', ''c'', ''d'')
						AND a.C_POSITION_FLAG NOT IN (''i'', ''j'', ''e'', ''f'', ''m'')
					GROUP BY
						a.l_date,
						a.l_fund_id )c,
	(
	SELECT
		a.l_date,
		a.l_fund_id ,
		Sum(CASE
               WHEN (a.c_Position_Flag = ''2'') AND (b.c_asset_class = ''9'') THEN
                abs(a.l_Current_Amount) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, 0, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') * sf_Currency_Rate_GZ(a.l_Date,
      b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No) ELSE 0 END) KTZC2,
		Sum(CASE
               WHEN (a.c_Position_Flag = ''1'') AND (b.c_asset_class = ''9'') THEN
                abs(a.l_Current_Amount) * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, 0, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') * sf_Currency_Rate_GZ(a.l_Date,
      b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No) ELSE 0 END) DTZC,
		Sum(CASE
               WHEN (a.c_Position_Flag = ''2'') AND (b.c_asset_class = ''9'') THEN
                a.l_Current_Amount * sf_avg_price_new(a.l_fund_id, a.vc_inter_code, a.c_invest_type, a.l_date, 0, ''1'', d.c_out_bond_type, 0, 0, ''1'', d.l_business_date, d.c_invest_direction, d.c_long_stop_type, d.c_etf_value_type, d.c_accountant_type, d.c_bond_stop_type, d.c_calculate_type, d.c_class_bond_type, b.c_Market_No, b.c_Stock_Type, b.Vc_Busin_Classes, b.Vc_Mixed_Type, b.En_Avg_Price, b.En_Fair_Price2, b.En_Yesterday_Close_Price, b.En_Last_Price, b.c_Long_Stop_Flag, b.Vc_Asset_Relative_Code, b.c_Stop_Flag, b.l_total_lock_days, b.l_left_lock_days, b.c_Asset_Class, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, d.c_exchange_abs_type, d.c_bank_abs_type, d.c_exchange_net_type, 0, b.vc_reference_fa_code, a.c_position_flag, d.c_inactive_type, b.c_trade_active, d.c_zq_gzms, d.c_yhjzq_price_source, d.c_jyszq_price_source, 1, '''' , d.C_JYSSMZ_VALUE_TYPE , d.C_GZXYZR_VALUE_TYPE , d.l_valuemodel_id, b.en_zzd_price , b.en_zzd_price2 , b.en_zz_price , b.en_zz_price2, ''-2'', ''!'', 0, 0, 0, ''0'', ''0'', ''0'', b.l_market_deal_amount, b.l_listing_date, b.en_issuer_price, b.c_stock_fee_type, ''2'', ''1'', ''1'', ''0'', ''1'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''0'', ''1'', ''1'', ''0'', d.c_bankbond_gz_decimal, d.l_sjsgzj_ws, d.l_shzqgzj_ws, d.l_sjskzzgzj_wz, d.c_jysqjjyzq_value_mode, d.l_shsmz_ws, d.l_shkzzgzj_ws, d.c_yxg_price_source, d.c_resaccount_type, d.c_auprice_value_type, d.c_shau_value_type, d.c_tax_type, ''-2'', ''-2'') * sf_Currency_Rate_GZ(a.l_Date,
      b.VC_TRADE_CURRENCY_NO, d.Vc_Currency_No, d.l_Fund_Id, d.l_Set_No) ELSE 0 END) KTZC,
		sum(CASE WHEN b.c_asset_class = ''9'' THEN nvl(a.EN_TODAY_PROFIT, 0) ELSE 0 END ) EN_TODAY_PROFIT
	FROM
		tfundstock a,
		tstockinfo b,
		tfundinfo d
	WHERE
		1 = 1
		AND a.vc_inter_code = b.vc_inter_code
		AND a.l_fund_id = d.l_fund_id
		AND d.c_fund_status NOT IN (''4'', ''5'', ''6'')
			AND EXISTS( SELECT 1 FROM topfundright WHERE Topfundright.l_Fund_Id = a.l_Fund_Id AND Topfundright.c_Layer = ''1'' AND Topfundright.l_Operator_No = 1000 AND Instr(Topfundright.Vc_Rights, ''1'') > 0 )
				AND a.C_POSITION_FLAG NOT IN (''5'', ''6'', ''7'', ''c'', ''d'')
					AND a.C_POSITION_FLAG NOT IN (''i'', ''j'', ''e'', ''f'', ''m'')
				GROUP BY
					a.l_date,
					a.l_fund_id )f,
	(

	SELECT

		a.l_date,

		a.l_fund_id,
		d.vc_currency_no,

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
		a.l_fund_id,
		d.vc_currency_no) absx
WHERE
	1 = 1
	AND a.l_fund_id = b.l_fund_id
	AND a.l_fund_id = absx.l_fund_id(+)
	AND a.l_date = absx.l_date(+)
	AND a.vc_currency_no = absx.vc_currency_no(+)
	AND a.l_fund_id = c.l_fund_id(+)
	AND b.l_local_custodian = e.l_bank_no(+)
	AND a.l_fund_id = f.l_fund_id(+)
	AND a.l_fund_id = d.l_layer_id(+)
	AND a.l_date = d.l_date(+)
	AND a.l_fund_id = om.l_fund_id(+)
	AND a.l_fund_id = er.l_fund_id(+)
	AND a.l_fund_id = ul.l_fund_id(+)
	AND a.l_fund_id = ad.l_fund_id(+)
	AND a.l_fund_id = thg.l_fund_id(+)
	AND a.l_date = thg.l_date(+)
	AND a.l_fund_id = tp.l_fund_id(+)
	AND a.l_date = tp.l_date(+)
	AND b.c_fund_status NOT IN (''4'', ''5'', ''6'')
	AND rownum <= 150000) t where (:L_FUND_ID IS NULL OR LENGTH(:L_FUND_ID) = 0 OR INSTR('','' || :L_FUND_ID || '','', '','' || TO_CHAR(L_FUND_ID) || '','') > 0)'),
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

-- 初始化入参配置：当前库查询不传业务日期，仅按产品编号做外层过滤。
DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-fundasset');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-fundasset', 1, '产品编号', 'Y', 'productId', NULL, 'L_FUND_ID');

-- 初始化出参配置：参考 ZJ 产品资产查询的重点数值指标，不配置名称、类型和占比类指标。
DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-fundasset');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 1, 'Y', '业务日期', 'BUSIDATE', 'L_DATE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 2, 'Y', '产品编号', 'PRODUCT_ID', 'L_FUND_ID', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 3, 'N', '产品净资产', 'PRODUCT_NETASSET', 'EN_ALL_ASSET', '4', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 4, 'N', '产品总资产', 'PRODUCT_TOTALASSET', 'EN_FUND_TOTAL_VALUE', '2', '', NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 5, 'N', '产品份额', 'PRODUCT_SHARE', 'EN_FUND_SHARE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 6, 'N', '单位净值', 'NAV', 'EN_PER_VALUE', '4', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 7, 'N', '昨日单位净值', 'LAST_NAV', 'EN_LAST_PER_VALUE', '4', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 8, 'N', '当前现金余额', 'T1_CASH_BAL', 'EN_CURRENT_CASH', '2', NULL,NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 9, 'N', '当日买入金额', 'TD_BUYAMT', 'EN_BUY_BALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 10, 'N', '当日卖出金额', 'TD_SELLAMT', 'EN_SALE_BALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 11, 'N', '股票资产', 'STK_ASSET', 'EN_STOCK_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 12, 'N', '债券资产', 'BOND_ASSET', 'EN_BOND_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 13, 'N', '基金资产', 'FUND_ASSET', 'EN_FUND_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 14, 'N', '权证资产', 'WARRANT_ASSET', 'EN_WARRANT_ASSET', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
--  VALUES('A8-O32-fundasset', 15, 'N', '其他资产', 'OTH_ASSET', 'EN_OTHER_ASSET', '2', NULL, '');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 16, 'N', '回购资产', 'BUYBACK_ASSET', 'EN_HG_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 17, 'N', '交易所融资回购资产', 'EXCH_RZ_BUYBACK_ASSET', 'EN_JYS_RZHGBALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 18, 'N', '交易所融券回购资产', 'EXCH_RQ_BUYBACK_ASSET', 'EN_JYS_RQHGBALANCE', '2', '-EXCH_RQ_BUYBACK_ASSET', '-EN_JYS_RQHGBALANCE');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 19, 'N', '银行间融资回购资产', 'IB_RZ_BUYBACK_ASSET', 'EN_YH_RZHGBALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 20, 'N', '银行间融券回购资产', 'IB_RQ_BUYBACK_ASSET', 'EN_YH_RQHGBALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 21, 'N', '应收款', 'RECV_AMT', 'EN_OTHER_PROFIT', '2', NULL, 'EN_OTHER_PROFIT');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 22, 'N', '应付款', 'PAYOUT', 'EN_OTHER_EXPENSE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 23, 'N', '期货现金余额', 'FT_CASH_BAL', 'EN_FUTURES_BALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 24, 'N', '期货保证金', 'FT_MARGIN', 'EN_FUTURES_DEPOSIT', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 25, 'N', '资产支持证券资产', 'ABS_ASSET', 'EN_BOND_ASSET_ABS', '2', NULL, '');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 26, 'N', '资产支持证券成本', 'ABS_COST', 'EN_BOND_ABS_INVEST', '2', NULL, 'EN_BOND_ABS_INVEST');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 27, 'N', '期初回购融券资产', 'BB_RQ_ASSET', 'EN_JYS_RQHGBALANCE', '2', NULL, '-EN_JYS_RQHGBALANCE-EN_YH_RQHGBALANCE');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 28, 'N', '期初回购融资资产', 'BB_RZ_ASSET', 'EN_JYS_RZHGBALANCE', '2', NULL, '-EN_JYS_RZHGBALANCE-EN_YH_RZHGBALANCE');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 29, 'N', '债券成本', 'BOND_COST', 'EN_BOND_INVEST', '2', 'BOND_COST+ABS_COST', NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 31, 'N', '现金资产', 'CASH_ASSET', 'EN_CASH_ASSET', '2', NULL, 'EN_CASH_ASSET+EN_FUTURES_BALANCE');
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 32, 'N', '基金成本', 'FUND_COST', 'EN_FUND_INVEST', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 33, 'N', '累计单位净值', 'TOTAL_NAV', 'EN_TOTAL_NAV', '4', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 34, 'N', '新股申购款', 'NEW_STK_APPAMT', 'SGASSET', '2', NULL, NULL);
 INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 35, 'N', '期权资产', 'OPT_MKT_VAL', 'EN_OPTION_ASSET', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 36, 'N', '其他资产', 'OTH_ASSET', 'EN_OTHER_ASSET', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 37, 'N', '应付款', 'PAYOUT', 'EN_OTHER_EXPENSE', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 39, 'N', '产品份额', 'PRODUCT_SHARE', 'EN_FUND_SHARE', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 40, 'N', '产品总资产', 'PRODUCT_TOTALASSET', 'EN_FUND_TOTAL_VALUE', '2', NULL, 'EN_FUND_TOTAL_VALUE+EN_FUTURES_BALANCE - EN_FUTURES_DEPOSIT - EN_FUTURES_PREPARE');
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 44, 'N', '股票资产', 'STK_ASSET', 'EN_STOCK_ASSET', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 45, 'N', '股票成本', 'STK_COST', 'EN_STOCK_INVEST', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 48, 'N', '当日买入金额', 'TD_BUYAMT', 'EN_BUY_BALANCE', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 49, 'N', '当日新股申购款', 'TD_NEW_STK_APPAMT', 'EN_BUY_STOCK_VALUE', '2', NULL, 'EN_BUY_STOCK_VALUE-EN_SALE_STOCK_VALUE');
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 50, 'N', '当日卖出金额', 'TD_SELLAMT', 'EN_SALE_BALANCE', '2', NULL, NULL);
INSERT INTO a8trd_qy.icc_compare_output_field
(SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
VALUES('A8-O32-fundasset', 51, 'N', '累计盈亏', 'TOTAL_PROFIT', 'EN_ACCUMULATE_PROFIT', '2', NULL, NULL);
-- INSERT INTO a8trd_qy.icc_compare_output_field
-- (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF)
-- VALUES('A8-O32-fundasset', 52, 'N', '权证资产', 'WARRANT_ASSET', 'EN_WARRANT_ASSET', '2', NULL, NULL);
COMMIT;
