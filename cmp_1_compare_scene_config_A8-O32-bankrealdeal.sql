-- ============================================================
-- 银行间成交流水场景配置
-- O32 结果 SQL 来源：docs/O32查询SQL.docx “银行间成交回报”
-- 出参字段来源：docs/银行间成交回报_指定字段中英文对应.csv
-- ============================================================

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE = 'A8-O32-bankrealdeal';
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
    'A8-O32-bankrealdeal',
    '银行间成交流水查询',
    'A8',
    'DB',
    'A8',
    'select * from (select

                '''' as BUSIDATE,

        a.MATCHDATE,
        a.MATCH_TIME,
        a.PRODUCT_ID,
        a.PRODUCT_NAME,
        a.PROJECT_ID,
        a.PROJECT_NAME,
        a.COMB_ID,
        a.COMB_NAME,
        /* 分合笔标识，A8没有 */
        a.SCR_CODE,
        a.SCR_NAME,
        a.SCR_TYPE,
        e.SCR_ID,
        a.BSFLAG,
        a.MATCH_STATUS,
        a.MATCH_QTY,
        a.MATCH_AMT,
        a.FST_CLEARAMT,
        a.DUE_CLEARAMT,
        a.FEE,
        CASE WHEN a.BSFLAG IN (''QM'',''QN'') THEN 0 ELSE a.FST_NETPRICE END AS FST_NETPRICE,
        a.FULL_PRICE,
        a.DUE_NETPRICE,
        a.DUE_FULLPRICE,
        CASE WHEN a.BSFLAG IN (''0Q'',''0R'',''3d'',''3e'',''QM'',''QN'') THEN a.MATCH_PRICE
        WHEN a.BSFLAG IN (''0M'',''0N'') THEN b.INS_PRICE
        ELSE 0 END AS BB_INTRRATE,
        a.BB_DAYS,
        a.REAL_USEDCASH_DAYS,
        CASE WHEN a.BSFLAG IN (''0M'',''0N'',''3M'',''3N'') THEN a.EXEC_YLD * 100 ELSE a.DUE_YLD * 100 END AS DUE_YLD,
        /* 行权收益率 - 与queryAllMatchRecords一致 */
        CASE WHEN a.BSFLAG IN (''0M'',''0N'',''3M'',''3N'') THEN 0 ELSE a.EXEC_YLD * 100 END AS EXEC_YLD,
        a.CLEAR_SPD,
        a.FST_SETT_DATE,
        a.FST_SETTMTD,
        a.DUESETT_DATE,
        a.DUE_SETTMTD,
        a.RIVAL_NAME,
        a.RIVAL_ID,
        a.SELF_TRADER,
        f.USERNAME as SELF_TRADER_NAME,
        a.MATCH_TYPE,
        a.EXTERNAL_SNO,/*关联外汇序号*/
        a.OUT_MATCHSNO,/*关联外汇编号*/
        a.MATCH_SRC, /*成交来源*/
        a.INS_SNO,
        a.INS_MOD_SNO,
        a.MATCHSNO,
        a.REMARK,
        g.PRODUCT_TYPE,
        CASE WHEN c.FIELD_NAME = ''usedBonddebQty'' THEN c.FIELD_CODE ELSE '' '' END AS BUY_OUT_MATCH_QTY,
        CASE WHEN d.FIELD_NAME = ''usedRqQty'' THEN d.FIELD_CODE ELSE '' '' END  AS BOND_DEBIT_MATCH_QTY,
        ''-1'' as PLEDGE_QTY,
        ''-1'' as FACE_TOTALAMT,
        ''-1'' as CONVT_AMT,
        ''-1'' as CONVT_RATIO,
        a.SECUID,
        a.MKT_CODE
        from OMS_BANK_MATCH a
        left join OMS_INSTRUCTSTOCK b ON a.INS_SNO = b.INS_SNO AND a.INS_MOD_SNO = b.INS_MOD_SNO AND a.SCR_CODE = b.SCR_CODE and a.MKT_CODE = b.MKT_CODE
        left join (select * from OMS_INS_BUSI_EXT_FIELD m where m.FIELD_NAME = ''usedBonddebQty'') c on a.INS_SNO = c.INS_SNO and a.INS_MOD_SNO = c.INS_MOD_SNO
        left join (select * from OMS_INS_BUSI_EXT_FIELD m where m.FIELD_NAME = ''usedRqQty'') d on a.INS_SNO = d.INS_SNO and a.INS_MOD_SNO = d.INS_MOD_SNO
        left join OMC_STOCK e ON a.SCR_CODE = e.SCR_CODE and a.MKT_CODE = e.MKT_CODE
        left join KD_USERID f ON a.SELF_TRADER = f.USERID
        left join OMC_FUND g ON a.PRODUCT_ID = g.PRODUCT_ID) orderTab
        order by MATCHDATE DESC,MATCHSNO',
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
		/*+ #HINT#145# */
		b.c_asset_class C_ASSET_CLASS,
		a.c_busin_class C_BUSIN_CLASS,
		'' '' C_CHANNEL_TYPE,
		a.c_deal_origin C_DEAL_ORIGIN,
		(CASE
			WHEN a.c_entrust_direction IN (''5'', ''6'', ''?'', ''-'')
				THEN a.c_first_settle_type
			WHEN a.c_entrust_direction IN (''3'', ''4'')
			OR (a.c_busin_class = ''N''
			AND a.c_entrust_direction IN (''c'', ''d''))
				THEN a.c_first_settle_type
			ELSE '' ''
		END) C_FIRST_SETTLE_TYPE,
		(CASE
			WHEN a.c_entrust_direction IN (''3'', ''4'')
			OR (a.c_busin_class = ''N''
			AND a.c_entrust_direction IN (''c'', ''d''))
                                                    THEN a.c_first_settle_type
			ELSE '' ''
		END) C_FIRST_SETTLE_TYPE_BOND,
		d.c_fund_type C_FUND_TYPE,
		ti.c_guarantor_appraise C_GUARANTOR_APPRAISE,
		a.c_insider_trading C_INSIDER_TRADING,
		th.C_INSIDE_APPRAISE C_INSIDE_APPRAISE,
		a.c_invest_type C_INVEST_TYPE,
		'' '' C_INVEST_TYPE_NEW,
		ti.c_inside_appraise C_ISSUER_INSIDE_APPRAISE,
		ti.c_outer_appraise C_ISSUER_OUTER_APPRAISE,
		'' '' C_IS_BONDCONNECT,
		'' '' C_IS_INTERCONNECTION,
		tr.C_ORGMASTERORSLAVE C_ORGMASTERORSLAVE,
		th.C_OUTER_APPRAISE C_OUTER_APPRAISE,
		a.c_payment_method C_PAYMENT_METHOD,
		'' '' C_RIVAL_MARKET,
		a.c_second_settle_type C_SECOND_SETTLE_TYPE,
		'' '' C_SELF_MARKET,
		decode(a.C_SETTLE_FLAG, ''1'', ''交收失败'', ''未交收失败'') C_SETTLE_FLAG,
		a.c_status C_STATUS,
		i.c_trade_type C_TRADE_TYPE,
		CASE
			WHEN th.vc_inter_code IS NOT NULL THEN th.C_TRUSTEE
			ELSE db.C_TRUSTEE
		END C_TRUSTEE,
		a.en_first_clear_balance * dd.en_mid_price / nvl(NULLIF(dd.l_unit_amount, 0), 1)* 100 / NULLIF(nvl(fa.EN_FUND_VALUE, 0), 0) EN_BALANCE_FUNDVALUE_RATIO,
		0 EN_BOND_INTEREST,
		b.C_MARKET_NO C_MARKET_NO,
		(
                CASE
			WHEN a.C_ENTRUST_DIRECTION = ''O''
			OR a.C_ENTRUST_DIRECTION IN (''11'', ''12'', ''13'') THEN
                        ''00''
			WHEN a.C_ENTRUST_DIRECTION IN (''P'', ''p'')
			OR (a.C_ENTRUST_DIRECTION = ''C''
			AND b.C_MARKET_NO = ''6'') THEN
                        ''03''
			WHEN a.C_ENTRUST_DIRECTION IN (''Q'', ''q'') THEN
                        ''04''
			WHEN a.C_ENTRUST_DIRECTION = ''D''
			OR (a.C_ENTRUST_DIRECTION = ''r''
			AND b.C_MARKET_NO IN (''1'', ''2'')) THEN
                        ''05''
			WHEN a.C_ENTRUST_DIRECTION = ''z'' THEN
                        ''06''
			WHEN a.C_ENTRUST_DIRECTION = ''33'' THEN
                        ''07''
			WHEN a.C_ENTRUST_DIRECTION = ''34'' THEN
                        ''08''
			WHEN a.C_ENTRUST_DIRECTION = ''1'' THEN
                        ''0B''
			WHEN a.C_ENTRUST_DIRECTION = ''2'' THEN
                        ''0S''
			WHEN a.C_ENTRUST_DIRECTION = ''C''
			AND b.C_MARKET_NO = ''5'' THEN
                        ''2B''
			WHEN a.C_ENTRUST_DIRECTION = ''C'' THEN
                        ''0D''
			WHEN a.C_ENTRUST_DIRECTION = ''b'' THEN
                        ''0E''
			WHEN a.C_ENTRUST_DIRECTION = ''A'' THEN
                        ''0G''
			WHEN a.C_ENTRUST_DIRECTION = ''B'' THEN
                        ''0H''
			WHEN a.C_ENTRUST_DIRECTION = ''9'' THEN
                        ''0J''
			WHEN a.C_ENTRUST_DIRECTION = ''E'' THEN
                        ''0k''
			WHEN a.C_ENTRUST_DIRECTION IN (''T'') THEN
                        ''0n''
			WHEN a.C_ENTRUST_DIRECTION IN (''U'') THEN
                        ''0p''
			WHEN a.C_ENTRUST_DIRECTION = ''5'' THEN
                        ''0R''
			WHEN a.C_ENTRUST_DIRECTION = ''6'' THEN
                        ''0Q''
			WHEN a.C_ENTRUST_DIRECTION = ''e'' THEN
                        ''0u''
			WHEN a.C_ENTRUST_DIRECTION = ''f'' THEN
                        ''0v''
			WHEN a.C_ENTRUST_DIRECTION = ''0'' THEN
                        ''0Y''
			WHEN a.C_ENTRUST_DIRECTION = ''G'' THEN
                        ''0Z''
			WHEN a.C_ENTRUST_DIRECTION = ''g'' THEN
                        ''0z''
			WHEN a.C_ENTRUST_DIRECTION = ''15'' THEN
                        ''0b''
			WHEN a.C_ENTRUST_DIRECTION = ''16'' THEN
                        ''0c''
			WHEN a.C_ENTRUST_DIRECTION = ''V''
			AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1U''
			WHEN a.C_ENTRUST_DIRECTION = ''Y''
			AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1V''
			WHEN a.C_ENTRUST_DIRECTION = ''X''
			AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1W''
			WHEN a.C_ENTRUST_DIRECTION = ''W''
			AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1X''
			WHEN a.C_ENTRUST_DIRECTION = ''1k'' THEN
                        ''1a''
			WHEN a.C_ENTRUST_DIRECTION = ''K'' THEN
                        ''2C''
			WHEN a.C_ENTRUST_DIRECTION = ''F'' THEN
                        ''2D''
			WHEN a.C_ENTRUST_DIRECTION = ''i'' THEN
                        ''2G''
			WHEN a.C_ENTRUST_DIRECTION = ''1e'' THEN
                        ''2Y''
			WHEN a.C_ENTRUST_DIRECTION = ''20'' THEN
                        ''2y''
			WHEN a.C_ENTRUST_DIRECTION = ''3'' THEN
                        ''3B''
			WHEN a.C_ENTRUST_DIRECTION IN (''18'', ''8'', ''38'', ''40'', ''43'') THEN
                        ''3Q''
			WHEN a.C_ENTRUST_DIRECTION IN (''17'', ''7'', ''37'', ''39'', ''42'') THEN
                        ''3R''
			WHEN a.C_ENTRUST_DIRECTION = ''4'' THEN
                        ''3S''
			WHEN a.C_ENTRUST_DIRECTION = ''26'' THEN
                        ''3d''
			WHEN a.C_ENTRUST_DIRECTION = ''27'' THEN
                        ''3e''
			WHEN a.C_ENTRUST_DIRECTION = ''{'' THEN
                        ''4B''
			WHEN a.C_ENTRUST_DIRECTION = ''*'' THEN
                        ''4M''
			WHEN a.C_ENTRUST_DIRECTION = ''+'' THEN
                        ''4N''
			WHEN a.C_ENTRUST_DIRECTION = ''['' THEN
                        ''4S''
			WHEN a.C_ENTRUST_DIRECTION = '']'' THEN
                        ''5B''
			WHEN a.C_ENTRUST_DIRECTION = ''}'' THEN
                        ''5S''
			WHEN a.C_ENTRUST_DIRECTION = ''`'' THEN
                        ''6B''
			WHEN a.C_ENTRUST_DIRECTION = ''V''
			AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7A''
			WHEN a.C_ENTRUST_DIRECTION = ''Y''
			AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7B''
			WHEN a.C_ENTRUST_DIRECTION = ''X''
			AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7C''
			WHEN a.C_ENTRUST_DIRECTION = ''W''
			AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7D''
			WHEN a.C_ENTRUST_DIRECTION = ''R'' THEN
                        ''7G''
			WHEN a.C_ENTRUST_DIRECTION = ''67'' THEN
                        ''7H''
			WHEN a.C_ENTRUST_DIRECTION = ''68'' THEN
                        ''7I''
			WHEN a.C_ENTRUST_DIRECTION = ''S'' THEN
                        ''7J''
			WHEN a.C_ENTRUST_DIRECTION = ''71'' THEN
                        ''7K''
			WHEN a.C_ENTRUST_DIRECTION = ''23'' THEN
                        ''7S''
			WHEN a.C_ENTRUST_DIRECTION = ''N'' THEN
                        ''7e''
			WHEN a.C_ENTRUST_DIRECTION = ''m'' THEN
                        ''85''
			WHEN a.C_ENTRUST_DIRECTION = ''n'' THEN
                        ''86''
			WHEN a.C_ENTRUST_DIRECTION = ''2t'' THEN
                        ''FU''
			WHEN a.C_ENTRUST_DIRECTION = ''2s'' THEN
                        ''FV''
			WHEN a.C_ENTRUST_DIRECTION = ''?'' THEN
                        ''QM''
			WHEN a.C_ENTRUST_DIRECTION = ''-'' THEN
                        ''QN''
			ELSE
                        ''-''
		END
            ) C_ENTRUST_DIRECTION,
		(
                CASE
			WHEN a.C_ENTRUST_DIRECTION IN (''3'', ''4'') THEN
                        NVL(a.EN_DEAL_BALANCE, 0)
			WHEN a.C_ENTRUST_DIRECTION IN (''5'', ''6'')
			AND a.C_BUSIN_CLASS = ''2'' THEN
                        NVL(a.EN_BALANCE, 0)
			ELSE
                        0
		END
            ) EN_DEAL_BALANCE,
		(CASE
			WHEN b.c_asset_class = ''3''
			AND th.c_investor_operation_type <> ''0'' THEN
     round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, CASE WHEN th.C_NET_PRICE = ''0'' THEN a.en_first_full_price
     ELSE a.en_first_net_price END, th.l_investor_operation_date, ''2''), 6)
		END) EN_BOND_YIELD_XQ,
		(Nvl(a.en_second_mature_yield, 0) - Nvl(th.EN_FAIR_YIELD_RATIO, 0)) * 100 EN_CZ_MATURE_FAIR,
		0 EN_DEALER_PAY_FEE,
		a.En_Balance / 10000 EN_FACE_BALANCE,
		round(nvl(th.En_Fair_Yield_Ratio, 0) * 100, 2) EN_FAIR_YIELD_RATIO,
		a.EN_FEE EN_FEE,
		a.en_first_clear_balance EN_FIRST_CLEAR_BALANCE,
		a.en_first_clear_balance * dd.en_mid_price / nvl(NULLIF(dd.l_unit_amount, 0), 1) EN_FIRST_CLEAR_BALANCE_BB,
		a.en_first_full_price EN_FIRST_FULL_PRICE,
		a.en_first_net_price EN_FIRST_NET_PRICE,
		(CASE
			WHEN th.C_NET_PRICE = ''1'' THEN round(decode(b.EN_YESTERDAY_CLOSE_PRICE, 0, 0,(a.EN_FIRST_NET_PRICE - b.EN_YESTERDAY_CLOSE_PRICE) / b.EN_YESTERDAY_CLOSE_PRICE) * 100, 2)
			ELSE round(decode(b.EN_YESTERDAY_CLOSE_PRICE, 0, 0,(a.En_First_Full_Price - b.EN_YESTERDAY_CLOSE_PRICE) / b.EN_YESTERDAY_CLOSE_PRICE) * 100, 2)
		END) EN_JGPL,
		0 EN_MIDDLE_FEE,
		0 EN_NOFEE_CLEAR_BALANCE,
		0 EN_NOFEE_FULL_PRICE,
		0 EN_NOFEE_MATURE_YIELD,
		0 EN_NOFEE_NET_PRICE,
		0 EN_OTHER_FEE_RATIO,
		CASE
		WHEN a.c_entrust_direction IN (''5'', ''6'', ''15'', ''16'')
		THEN a.EN_RATE
		ELSE 0 END EN_RATE,
		a.en_second_clear_balance EN_SECOND_CLEAR_BALANCE,
		a.en_second_mature_yield * 100 EN_SECOND_MATURE_YIELD,
		(CASE
			WHEN b.EN_ZZD_PRICE = 0
			OR b.EN_ZZD_PRICE IS NULL THEN b.EN_YESTERDAY_CLOSE_PRICE
			ELSE b.EN_ZZD_PRICE
		END) EN_YESTERDAY_CLOSE_PRICE,
		nvl(b.EN_ZZD_PRICE, 0) EN_ZZD_PRICE,
		CASE
			WHEN nvl(b.en_zzd_price, 0) > 0 THEN (a.en_first_net_price - b.en_zzd_price) / b.en_zzd_price * 100
			ELSE 0
		END EN_ZZD_PRICE_DIFF,
		nvl(b.en_zz_price, 0) EN_ZZ_PRICE,
		CASE
			WHEN nvl(b.en_zz_price, 0) > 0 THEN (a.en_first_net_price - b.en_zz_price) / b.en_zz_price * 100
			ELSE 0
		END EN_ZZ_PRICE_DIFF,
		a.l_date * 1000000 + 100000 + a.l_daily_instruction_no L_DAILY_INSTRUCTION_NO,
		to_char(a.l_date) L_DATE,
		CASE
			WHEN b.c_market_no <> ''5'' THEN decode(b.en_face_values, 0, a.En_Balance / 100, a.En_Balance / b.en_face_values)
			ELSE a.En_Balance / 100
		END L_DEAL_AMOUNT,
		C.l_operator_no L_DO_OPERATORNO,
		to_char(a.l_first_settle_date) L_FIRST_SETTLE_DATE,
		(CASE
			WHEN a.c_entrust_direction IN (''3'', ''4'')
			OR (a.c_busin_class = ''N''
			AND a.c_entrust_direction IN (''c'', ''d''))
                                                   THEN to_char(a.l_first_settle_date)
			ELSE '' ''
		END) L_FIRST_SETTLE_DATE_BOND,
		a.l_fund_id L_FUND_ID,
		a.l_hg_days L_HG_DAYS,
		0 L_REAL_TRADE_RIVAL_NO,
		to_char(a.l_second_settle_date) L_SECOND_SETTLE_DATE,
		a.l_Serial_No L_SERIAL_NO,
		CASE
			WHEN (a.c_busin_class = ''N''
			AND a.c_entrust_direction IN (''c'', ''d'')) THEN to_char(i.l_settle_speed)
			ELSE to_char(a.l_settle_speed)
		END L_SETTLE_SPEED,
		a.l_time L_TIME,
		to_char(a.l_trade_rival_no) L_TRADE_RIVAL_NO,
		tr.L_UPPER_BANK_ID L_UPPER_BANK_ID,
		a.l_use_days L_USE_DAYS,
		'' '' VC_ALL_NAME,
		'' '' VC_CHANNEL_NAME,
		decode(a.l_basecombi_id, ''-1'', ''缺省'', ''0'', ''缺省'', e.vc_combi_name) VC_COMBI_NAME,
		decode(a.l_basecombi_id, ''-1'', ''缺省'', ''0'', ''缺省'', e.vc_combi_no) VC_COMBI_NO,
		a.VC_COUNTERPTY_ACC_BANK_NAME VC_COUNTERPTY_ACC_BANK_NAME,
		a.VC_COUNTERPTY_ACC_BANK_NO VC_COUNTERPTY_ACC_BANK_NO,
		a.VC_COUNTERPTY_ACC_NAME VC_COUNTERPTY_ACC_NAME,
		a.VC_COUNTERPTY_ACC_NO VC_COUNTERPTY_ACC_NO,
		a.vc_deal_no VC_DEAL_NO,
		nvl(h1.vc_operator_name, h.vc_operator_name) VC_DIRECT_OPERATOR_NAME,
		CASE
			WHEN g.c_entrust_direction = ''5''
			AND b.c_stock_type = ''z'' THEN ''信用拆入''
			WHEN g.c_entrust_direction = ''6''
			AND b.c_stock_type = ''z'' THEN ''信用拆出''
			ELSE g.Vc_Entrustdir_Name
		END VC_ENTRUSTDIR_NAME,
		decode(a.l_fund_id, ''-1'', ''缺省'', ''0'', ''缺省'', d.VC_FUND_CAPTION) VC_FUND_CAPTION,
		decode(a.l_fund_id, ''-1'', ''缺省'', ''0'', ''缺省'', d.VC_FUND_CODE) VC_FUND_CODE,
		'' '' VC_FUND_MANAGERS,
		decode(a.l_fund_id, ''-1'', ''缺省'', ''0'', ''缺省'', d.vc_fund_name) VC_FUND_NAME,
		'' '' VC_GROUP_NAMES,
		'' '' VC_INSTITUTION_NAMES,
		b.VC_INTER_CODE VC_INTER_CODE,
		ti.vc_issuer_name VC_ISSUER_NAME,
		'' '' VC_MASTERORG_RIVAL_NAME,
		nvl(f1.vc_operator_name, f.vc_operator_name) VC_OPERATOR_NAME,
		(CASE
			WHEN a.c_source = ''1'' THEN a.vc_operator_name
			ELSE ''''
		END) VC_OUT_OPERATOR_NAME,
		a.vc_remark VC_REMARK,
		b.vc_report_code VC_REPORT_CODE,
		a.vc_rivaltrader_name VC_RIVALTRADER_NAME,
		a.VC_SELF_ACC_BANK_NAME VC_SELF_ACC_BANK_NAME,
		a.VC_SELF_ACC_BANK_NO VC_SELF_ACC_BANK_NO,
		a.VC_SELF_ACC_NAME VC_SELF_ACC_NAME,
		a.VC_SELF_ACC_NO VC_SELF_ACC_NO,
		'' '' VC_SOURCE_NO,
		b.vc_stock_name VC_STOCK_NAME,
		'' '' VC_SUMMARY,
		b.vc_trade_currency_no VC_TRADE_CURRENCY_NO,
		tr.VC_UPPER_BANK_NAME VC_UPPER_BANK_NAME,
		'' '' VC_VAGUE_FLAG
	FROM
		tbankrealdeal a ,
		(
		SELECT
			b.l_serial_no,
			b.l_date,
			max(c.c_trustee) c_trustee
		FROM
			TDEALHGMORTAGAGE b,
			tbondproperty c
		WHERE
			b.vc_inter_code = c.vc_inter_code
			AND b.l_date = c.l_date
			AND c.c_trustee IS NOT NULL
		GROUP BY
			b.l_serial_no,
			b.l_date) db,
		TSTOCKINFO b,
		tinstruction c,
		tbondproperty th,
		tinstructionstock i,
		TCOMBI e,
		toperator f,
		tentrustdirection g,
		toperator h,
		tbroker tb,
		TTRADERIVAL tr,
		TFUNDINFO d,
		TISSUER ti,
		vfundasset fa,
		Toperator h1,
		toperator f1,
		TCURRENCYRATE dd
	WHERE
		a.c_busin_class <> ''f''
		AND a.c_cancel_flag = ''0''
		AND b.c_market_no = ''5''
		AND a.L_SERIAL_NO = db.l_serial_no(+)
		AND a.l_date = db.l_date(+)
		AND a.vc_inter_code = b.vc_inter_code
		AND a.l_date = b.l_date
		AND a.l_daily_instruction_no = c.l_daily_instruction_no(+)
		AND a.L_INDEX_DAILY_MODIFY = c.L_INDEX_DAILY_MODIFY(+)
		AND a.vc_inter_code = th.vc_inter_code(+)
		AND a.l_daily_instruction_no = i.l_daily_instruction_no(+)
		AND a.c_invest_type = i.c_invest_type(+)
		AND a.l_basecombi_id = i.l_basecombi_id(+)
		AND a.c_entrust_direction = i.c_entrust_direction(+)
		AND a.vc_inter_code = i.vc_inter_code(+)
		AND a.l_index_daily_modify = i.l_index_daily_modify(+)
		AND a.l_basecombi_id = e.l_combi_id(+)
		AND c.l_operator_no = f.l_operator_no(+)
		AND b.c_market_no = g.c_market_no
		AND a.c_entrust_direction = g.c_entrust_direction
		AND c.l_direct_operator = h.l_operator_no(+)
		AND a.vc_broker_no = tb.vc_broker_no(+)
		AND a.L_TRADE_RIVAL_NO = tr.L_RIVAL_ID(+)
		AND a.l_fund_id = d.l_fund_id(+)
		AND b.l_company_id = ti.l_issuer_id(+)
		AND a.l_fund_id = fa.l_fund_id(+)
		AND a.l_Direct_Operator = h1.l_operator_no(+)
		AND a.l_operator_no = f1.l_operator_no(+)
		AND dd.vc_currency_source = b.vc_trade_currency_no
		AND dd.vc_currency_target = d.vc_currency_no
		AND dd.l_set_no = d.l_set_no
		AND dd.l_date = a.l_date
		AND nvl(e.c_combi_status, ''-1'') NOT IN (''2'', ''3'')
		AND a.l_date >= 20261022
		AND a.l_date <= 20261022
		AND (( (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_basecombi_id = a.l_basecombi_id
			AND TOPFUNDRIGHT.c_layer = ''3''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0 )
			OR nvl(a.l_basecombi_id,-1) = -1
				OR nvl(a.l_basecombi_id, 0) = 0 )
		AND EXISTS (
		SELECT
			1
		FROM
			toperator
		WHERE
			toperator.L_OPERATOR_NO = 1000
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || b.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) )
UNION ALL
	SELECT
		/*+ #HINT#145# */
		b.c_asset_class C_ASSET_CLASS,
		k.c_busin_class C_BUSIN_CLASS,
		'' '' C_CHANNEL_TYPE,
		k.c_deal_origin C_DEAL_ORIGIN,
		a.c_first_settle_type C_FIRST_SETTLE_TYPE,
		'''' C_FIRST_SETTLE_TYPE_BOND,
		d.c_fund_type C_FUND_TYPE,
		ti.c_guarantor_appraise C_GUARANTOR_APPRAISE,
		k.c_insider_trading C_INSIDER_TRADING,
		th.C_INSIDE_APPRAISE C_INSIDE_APPRAISE,
		'''' C_INVEST_TYPE,
		'' '' C_INVEST_TYPE_NEW,
		ti.c_inside_appraise C_ISSUER_INSIDE_APPRAISE,
		ti.c_outer_appraise C_ISSUER_OUTER_APPRAISE,
		'' '' C_IS_BONDCONNECT,
		'' '' C_IS_INTERCONNECTION,
		tr.C_ORGMASTERORSLAVE C_ORGMASTERORSLAVE,
		th.C_OUTER_APPRAISE C_OUTER_APPRAISE,
		k.c_payment_method C_PAYMENT_METHOD,
		'' '' C_RIVAL_MARKET,
		a.c_second_settle_type C_SECOND_SETTLE_TYPE,
		'' '' C_SELF_MARKET,
		decode(k.C_SETTLE_FLAG, ''1'', ''交收失败'', ''未交收失败'') C_SETTLE_FLAG,
		k.c_status C_STATUS,
		k.c_trade_type C_TRADE_TYPE,
		th.C_TRUSTEE C_TRUSTEE,
		k.en_first_clear_balance * 100 / NULLIF(fa.EN_FUND_VALUE, 0) EN_BALANCE_FUNDVALUE_RATIO,
		0 EN_BOND_INTEREST,
		b.C_MARKET_NO C_MARKET_NO,
		(
                CASE
			WHEN a.C_ENTRUST_DIRECTION = ''O''
				OR a.C_ENTRUST_DIRECTION IN (''11'', ''12'', ''13'') THEN
                        ''00''
				WHEN a.C_ENTRUST_DIRECTION IN (''P'', ''p'')
					OR (a.C_ENTRUST_DIRECTION = ''C''
						AND b.C_MARKET_NO = ''6'') THEN
                        ''03''
					WHEN a.C_ENTRUST_DIRECTION IN (''Q'', ''q'') THEN
                        ''04''
					WHEN a.C_ENTRUST_DIRECTION = ''D''
						OR (a.C_ENTRUST_DIRECTION = ''r''
							AND b.C_MARKET_NO IN (''1'', ''2'')) THEN
                        ''05''
						WHEN a.C_ENTRUST_DIRECTION = ''z'' THEN
                        ''06''
						WHEN a.C_ENTRUST_DIRECTION = ''33'' THEN
                        ''07''
						WHEN a.C_ENTRUST_DIRECTION = ''34'' THEN
                        ''08''
						WHEN a.C_ENTRUST_DIRECTION = ''1'' THEN
                        ''0B''
						WHEN a.C_ENTRUST_DIRECTION = ''2'' THEN
                        ''0S''
						WHEN a.C_ENTRUST_DIRECTION = ''C''
							AND b.C_MARKET_NO = ''5'' THEN
                        ''2B''
							WHEN a.C_ENTRUST_DIRECTION = ''C'' THEN
                        ''0D''
							WHEN a.C_ENTRUST_DIRECTION = ''b'' THEN
                        ''0E''
							WHEN a.C_ENTRUST_DIRECTION = ''A'' THEN
                        ''0G''
							WHEN a.C_ENTRUST_DIRECTION = ''B'' THEN
                        ''0H''
							WHEN a.C_ENTRUST_DIRECTION = ''9'' THEN
                        ''0J''
							WHEN a.C_ENTRUST_DIRECTION = ''E'' THEN
                        ''0k''
							WHEN a.C_ENTRUST_DIRECTION IN (''T'') THEN
                        ''0n''
							WHEN a.C_ENTRUST_DIRECTION IN (''U'') THEN
                        ''0p''
							WHEN a.C_ENTRUST_DIRECTION = ''5'' THEN
                        ''0R''
							WHEN a.C_ENTRUST_DIRECTION = ''6'' THEN
                        ''0Q''
							WHEN a.C_ENTRUST_DIRECTION = ''e'' THEN
                        ''0u''
							WHEN a.C_ENTRUST_DIRECTION = ''f'' THEN
                        ''0v''
							WHEN a.C_ENTRUST_DIRECTION = ''0'' THEN
                        ''0Y''
							WHEN a.C_ENTRUST_DIRECTION = ''G'' THEN
                        ''0Z''
							WHEN a.C_ENTRUST_DIRECTION = ''g'' THEN
                        ''0z''
							WHEN a.C_ENTRUST_DIRECTION = ''15'' THEN
                        ''0b''
							WHEN a.C_ENTRUST_DIRECTION = ''16'' THEN
                        ''0c''
							WHEN a.C_ENTRUST_DIRECTION = ''V''
								AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1U''
								WHEN a.C_ENTRUST_DIRECTION = ''Y''
									AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1V''
									WHEN a.C_ENTRUST_DIRECTION = ''X''
										AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1W''
										WHEN a.C_ENTRUST_DIRECTION = ''W''
											AND b.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
                        ''1X''
											WHEN a.C_ENTRUST_DIRECTION = ''1k'' THEN
                        ''1a''
											WHEN a.C_ENTRUST_DIRECTION = ''K'' THEN
                        ''2C''
											WHEN a.C_ENTRUST_DIRECTION = ''F'' THEN
                        ''2D''
											WHEN a.C_ENTRUST_DIRECTION = ''i'' THEN
                        ''2G''
											WHEN a.C_ENTRUST_DIRECTION = ''1e'' THEN
                        ''2Y''
											WHEN a.C_ENTRUST_DIRECTION = ''20'' THEN
                        ''2y''
											WHEN a.C_ENTRUST_DIRECTION = ''3'' THEN
                        ''3B''
											WHEN a.C_ENTRUST_DIRECTION IN (''18'', ''8'', ''38'', ''40'', ''43'') THEN
                        ''3Q''
											WHEN a.C_ENTRUST_DIRECTION IN (''17'', ''7'', ''37'', ''39'', ''42'') THEN
                        ''3R''
											WHEN a.C_ENTRUST_DIRECTION = ''4'' THEN
                        ''3S''
											WHEN a.C_ENTRUST_DIRECTION = ''26'' THEN
                        ''3d''
											WHEN a.C_ENTRUST_DIRECTION = ''27'' THEN
                        ''3e''
											WHEN a.C_ENTRUST_DIRECTION = ''{'' THEN
                        ''4B''
											WHEN a.C_ENTRUST_DIRECTION = ''*'' THEN
                        ''4M''
											WHEN a.C_ENTRUST_DIRECTION = ''+'' THEN
                        ''4N''
											WHEN a.C_ENTRUST_DIRECTION = ''['' THEN
                        ''4S''
											WHEN a.C_ENTRUST_DIRECTION = '']'' THEN
                        ''5B''
											WHEN a.C_ENTRUST_DIRECTION = ''}'' THEN
                        ''5S''
											WHEN a.C_ENTRUST_DIRECTION = ''`'' THEN
                        ''6B''
											WHEN a.C_ENTRUST_DIRECTION = ''V''
												AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7A''
												WHEN a.C_ENTRUST_DIRECTION = ''Y''
													AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7B''
													WHEN a.C_ENTRUST_DIRECTION = ''X''
														AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7C''
														WHEN a.C_ENTRUST_DIRECTION = ''W''
															AND b.C_MARKET_NO IN (''1'', ''2'') THEN
                        ''7D''
															WHEN a.C_ENTRUST_DIRECTION = ''R'' THEN
                        ''7G''
															WHEN a.C_ENTRUST_DIRECTION = ''67'' THEN
                        ''7H''
															WHEN a.C_ENTRUST_DIRECTION = ''68'' THEN
                        ''7I''
															WHEN a.C_ENTRUST_DIRECTION = ''S'' THEN
                        ''7J''
															WHEN a.C_ENTRUST_DIRECTION = ''71'' THEN
                        ''7K''
															WHEN a.C_ENTRUST_DIRECTION = ''23'' THEN
                        ''7S''
															WHEN a.C_ENTRUST_DIRECTION = ''N'' THEN
                        ''7e''
															WHEN a.C_ENTRUST_DIRECTION = ''m'' THEN
                        ''85''
															WHEN a.C_ENTRUST_DIRECTION = ''n'' THEN
                        ''86''
															WHEN a.C_ENTRUST_DIRECTION = ''2t'' THEN
                        ''FU''
															WHEN a.C_ENTRUST_DIRECTION = ''2s'' THEN
                        ''FV''
															WHEN a.C_ENTRUST_DIRECTION = ''?'' THEN
                        ''QM''
															WHEN a.C_ENTRUST_DIRECTION = ''-'' THEN
                        ''QN''
															ELSE
                        ''-''
														END
            ) C_ENTRUST_DIRECTION,
		k.EN_FIRST_CLEAR_BALANCE AS EN_DEAL_BALANCE,
		(CASE
			WHEN b.c_asset_class = ''3''
				AND th.c_investor_operation_type <> ''0'' THEN
     round(100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, CASE WHEN th.C_NET_PRICE = ''0'' THEN k.en_first_full_price
     ELSE k.en_first_net_price END, th.l_investor_operation_date, ''2'', ''1''), 6)
			END) EN_BOND_YIELD_XQ,
		(Nvl(k.en_second_mature_yield, 0) - Nvl(th.EN_FAIR_YIELD_RATIO, 0)) * 100 EN_CZ_MATURE_FAIR,
		0 EN_DEALER_PAY_FEE,
		k.En_Balance / 10000 EN_FACE_BALANCE,
		round(nvl(th.En_Fair_Yield_Ratio, 0) * 100, 2) EN_FAIR_YIELD_RATIO,
		k.EN_FEE EN_FEE,
		k.en_first_clear_balance EN_FIRST_CLEAR_BALANCE,
		k.en_first_clear_balance EN_FIRST_CLEAR_BALANCE_BB,
		k.en_first_full_price EN_FIRST_FULL_PRICE,
		k.en_first_net_price EN_FIRST_NET_PRICE,
		(CASE
			WHEN th.C_NET_PRICE = ''1'' THEN round(decode(b.EN_YESTERDAY_CLOSE_PRICE, 0, 0,(k.EN_FIRST_NET_PRICE - b.EN_YESTERDAY_CLOSE_PRICE) / b.EN_YESTERDAY_CLOSE_PRICE) * 100, 2)
			ELSE round(decode(b.EN_YESTERDAY_CLOSE_PRICE, 0, 0,(k.En_First_Full_Price - b.EN_YESTERDAY_CLOSE_PRICE) / b.EN_YESTERDAY_CLOSE_PRICE) * 100, 2)
		END) EN_JGPL,
		0 EN_MIDDLE_FEE,
		0 EN_NOFEE_CLEAR_BALANCE,
		0 EN_NOFEE_FULL_PRICE,
		0 EN_NOFEE_MATURE_YIELD,
		0 EN_NOFEE_NET_PRICE,
		0 EN_OTHER_FEE_RATIO,
		a.En_Hg_Ratio * 100 EN_RATE,
		Decode(a.c_Redeal_Flag, ''1'', a.En_Redeem_Balance, a.En_Instr_Redeem_Balance) EN_SECOND_CLEAR_BALANCE,
		k.En_Second_Mature_Yield * 100 EN_SECOND_MATURE_YIELD,
		(CASE
			WHEN b.EN_ZZD_PRICE = 0
				OR b.EN_ZZD_PRICE IS NULL THEN b.EN_YESTERDAY_CLOSE_PRICE
				ELSE b.EN_ZZD_PRICE
			END) EN_YESTERDAY_CLOSE_PRICE,
		nvl(b.EN_ZZD_PRICE, 0) EN_ZZD_PRICE,
		CASE
			WHEN nvl(b.en_zzd_price, 0) > 0 THEN (k.en_first_net_price - b.en_zzd_price) / b.en_zzd_price * 100
			ELSE 0
		END EN_ZZD_PRICE_DIFF,
		nvl(b.en_zz_price, 0) EN_ZZ_PRICE,
		CASE
			WHEN nvl(b.en_zz_price, 0) > 0 THEN (k.en_first_net_price - b.en_zz_price) / b.en_zz_price * 100
			ELSE 0
		END EN_ZZ_PRICE_DIFF,
		a.l_date * 1000000 + 100000 + a.l_daily_instruction_no L_DAILY_INSTRUCTION_NO,
		to_char(a.l_date) L_DATE,
		k.L_DEAL_AMOUNT L_DEAL_AMOUNT,
		a.l_ins_operator_no L_DO_OPERATORNO,
		to_char(a.l_start_date) L_FIRST_SETTLE_DATE,
		'''' L_FIRST_SETTLE_DATE_BOND,
		a.l_fund_id L_FUND_ID,
		a.l_hg_days L_HG_DAYS,
		0 L_REAL_TRADE_RIVAL_NO,
		To_Char(a.l_end_date) L_SECOND_SETTLE_DATE,
		k.l_Serial_No L_SERIAL_NO,
		To_Char(k.l_Settle_Speed) L_SETTLE_SPEED,
		k.l_time L_TIME,
		To_Char(a.l_Trade_Rival_No) L_TRADE_RIVAL_NO,
		tr.L_UPPER_BANK_ID L_UPPER_BANK_ID,
		a.l_Hg_Days L_USE_DAYS,
		'' '' VC_ALL_NAME,
		'' '' VC_CHANNEL_NAME,
		decode(a.l_basecombi_id, ''-1'', ''缺省'', ''0'', ''缺省'', e.vc_combi_name) VC_COMBI_NAME,
		decode(a.l_basecombi_id, ''-1'', ''缺省'', ''0'', ''缺省'', e.vc_combi_no) VC_COMBI_NO,
		k.VC_COUNTERPTY_ACC_BANK_NAME VC_COUNTERPTY_ACC_BANK_NAME,
		k.VC_COUNTERPTY_ACC_BANK_NO VC_COUNTERPTY_ACC_BANK_NO,
		k.VC_COUNTERPTY_ACC_NAME VC_COUNTERPTY_ACC_NAME,
		k.VC_COUNTERPTY_ACC_NO VC_COUNTERPTY_ACC_NO,
		k.vc_deal_no VC_DEAL_NO,
		c.Vc_Operator_Name VC_DIRECT_OPERATOR_NAME,
		g.Vc_Item_Name VC_ENTRUSTDIR_NAME,
		decode(a.l_fund_id, ''-1'', ''缺省'', ''0'', ''缺省'', d.VC_FUND_CAPTION) VC_FUND_CAPTION,
		decode(a.l_fund_id, ''-1'', ''缺省'', ''0'', ''缺省'', d.VC_FUND_CODE) VC_FUND_CODE,
		'' '' VC_FUND_MANAGERS,
		decode(a.l_fund_id, ''-1'', ''缺省'', ''0'', ''缺省'', d.vc_fund_name) VC_FUND_NAME,
		'' '' VC_GROUP_NAMES,
		'' '' VC_INSTITUTION_NAMES,
		b.VC_INTER_CODE VC_INTER_CODE,
		ti.vc_issuer_name VC_ISSUER_NAME,
		'' '' VC_MASTERORG_RIVAL_NAME,
		(CASE
			WHEN nvl(k.L_OPERATOR_NO, 0)= 0 THEN f.vc_operator_name
			ELSE ok.vc_operator_name
		END) VC_OPERATOR_NAME,
		k.vc_out_operator_name VC_OUT_OPERATOR_NAME,
		'''' VC_REMARK,
		b.vc_report_code VC_REPORT_CODE,
		k.VC_RIVALTRADER_NAME VC_RIVALTRADER_NAME,
		k.VC_SELF_ACC_BANK_NAME VC_SELF_ACC_BANK_NAME,
		k.VC_SELF_ACC_BANK_NO VC_SELF_ACC_BANK_NO,
		k.VC_SELF_ACC_NAME VC_SELF_ACC_NAME,
		k.VC_SELF_ACC_NO VC_SELF_ACC_NO,
		'' '' VC_SOURCE_NO,
		b.vc_stock_name VC_STOCK_NAME,
		'' '' VC_SUMMARY,
		'''' VC_TRADE_CURRENCY_NO,
		tr.VC_UPPER_BANK_NAME VC_UPPER_BANK_NAME,
		'' '' VC_VAGUE_FLAG
	FROM
		Tstockinfo b ,
		TFUNDINFO d,
		TCOMBI e,
		toperator f,
		Tdictionary g,
		tbondproperty th,
		toperator ok,
		TTRADERIVAL tr,
		(
		SELECT
			l_Operator_No l_Direct_Operator,
			Vc_Operator_Name
		FROM
			Toperator) c,
		TISSUER ti,
		vfundasset fa,
		(
		SELECT
			a.l_Date,
			a.l_daily_instruction_no,
			a.l_index_daily_modify,
			a.l_Fund_Id,
			a.l_basecombi_id,
			a.vc_inter_code,
			a.l_operator_no,
			a.En_Hg_Ratio,
			a.En_Redeem_Balance,
			a.En_Instr_Redeem_Balance,
			a.l_Redeem_Liquidate,
			a.l_Hg_Days,
			a.c_First_Settle_Type,
			decode(a.c_entrust_direction, ''1'', ''4'', ''3'') c_entrust_direction,
			a.c_entrust_direction c_entrust_direction2,
			a.c_Second_Settle_Type,
			a.l_Trade_Rival_No,
			''f'' c_Busin_Class,
			a.c_Redeal_Flag,
			b.l_Direct_Operator,
			a.l_start_date,
			a.l_end_date,
			b.VC_SUMMARY,
			b.c_source,
			b.l_operator_no l_ins_operator_no,
			b.C_SELF_MARKET,
			b.C_RIVAL_MARKET,
			b.C_IS_INTERCONNECTION,
			   b.VC_SOURCE_NO
		FROM
			Ttreatyhgdetail a,
			Tinstruction b
		WHERE
			a.l_Date = b.l_Direct_Date
			AND a.l_Date >= 20261022
			AND a.l_Date <= 20261022
			AND a.l_Daily_Instruction_No = b.l_Daily_Instruction_No
			AND a.l_Index_Daily_Modify = b.l_Index_Daily_Modify
			AND b.c_Instruction_Status = ''1''
			AND b.c_Busin_Class = ''f'') a,
		(
		SELECT
			Tb.l_Date,
			tb.L_OPERATOR_NO,
			min(Tb.l_time) l_time,
			Tb.l_Daily_Instruction_No,
			tb.c_Entrust_Direction,
			Tb.Vc_Inter_Code,
			Max(Tb.Vc_Deal_No) Vc_Deal_No,
			max(Tb.l_Serial_No) l_Serial_No,
			Nvl(Sum(Tb.En_Balance / 100), 0) l_Deal_Amount,
			Decode(Nvl(Sum(Tb.En_Balance / 100), 0), 0, 0, Sum(Tb.En_Balance / 100 * Tb.En_First_Net_Price) / Sum(Tb.En_Balance / 100))
    En_First_Net_Price,
			Decode(Nvl(Sum(Tb.En_Balance / 100), 0), 0, 0, Sum(Tb.En_Balance / 100 * Tb.En_First_Full_Price) /
    Sum(Tb.En_Balance / 100)) En_First_Full_Price,
			Sum(Tb.En_First_Clear_Balance) En_First_Clear_Balance,
			Sum(Tb.En_Fee)
    En_Fee,
			min(Nvl(Tb.l_Settle_Speed, 0)) l_Settle_Speed,
			Max(Tb.c_Busin_Class) c_Busin_Class,
			Max(Tb.En_Second_Mature_Yield) En_Second_Mature_Yield,
			Max(Tb.c_Status) c_Status,
			min(i.c_trade_type) c_trade_type,
			Max(Tb.vc_rivaltrader_id) vc_rivaltrader_id,
			max(tb.VC_RIVALTRADER_NAME) VC_RIVALTRADER_NAME,
			max(tb.C_SETTLE_FLAG) C_SETTLE_FLAG,
			sum(tb.En_Balance) En_Balance,
			(CASE
				WHEN max(Tb.c_source) = ''1'' THEN max(Tb.vc_operator_name)
				ELSE ''''
			END) vc_out_operator_name,
			(CASE
				WHEN count(DISTINCT(tb.Vc_Self_Acc_No)) > 1 THEN ''混合''
				ELSE max(tb.Vc_Self_Acc_No)
			END) Vc_Self_Acc_No,
			(CASE
				WHEN count(DISTINCT(tb.VC_SELF_ACC_NAME)) > 1 THEN ''混合''
				ELSE max(tb.VC_SELF_ACC_NAME)
			END) VC_SELF_ACC_NAME,
			(CASE
				WHEN count(DISTINCT(tb.VC_SELF_ACC_BANK_NO)) > 1 THEN ''混合''
				ELSE max(tb.VC_SELF_ACC_BANK_NO)
			END) VC_SELF_ACC_BANK_NO,
			(CASE
				WHEN count(DISTINCT(tb.VC_SELF_ACC_BANK_NAME)) > 1 THEN ''混合''
				ELSE max(tb.VC_SELF_ACC_BANK_NAME)
			END) VC_SELF_ACC_BANK_NAME,
			(CASE
				WHEN count(DISTINCT(tb.VC_COUNTERPTY_ACC_NO)) > 1 THEN ''混合''
				ELSE max(tb.VC_COUNTERPTY_ACC_NO)
			END) VC_COUNTERPTY_ACC_NO,
			(CASE
				WHEN count(DISTINCT(tb.VC_COUNTERPTY_ACC_NAME)) > 1 THEN ''混合''
				ELSE max(tb.VC_COUNTERPTY_ACC_NAME)
			END) VC_COUNTERPTY_ACC_NAME,
			(CASE
				WHEN count(DISTINCT(tb.VC_COUNTERPTY_ACC_BANK_NO)) > 1 THEN ''混合''
				ELSE max(tb.VC_COUNTERPTY_ACC_BANK_NO)
			END) VC_COUNTERPTY_ACC_BANK_NO,
			(CASE
				WHEN count(DISTINCT(tb.VC_COUNTERPTY_ACC_BANK_NAME)) > 1 THEN ''混合''
				ELSE max(tb.VC_COUNTERPTY_ACC_BANK_NAME)
			END) VC_COUNTERPTY_ACC_BANK_NAME,
			max(nvl(tb.en_nofee_net_price, 0)) en_nofee_net_price,
			max(nvl(tb.en_nofee_full_price, 0)) en_nofee_full_price,
			max(nvl(tb.en_nofee_mature_yield, 0)* 100) en_nofee_mature_yield,
			max(nvl(tb.en_nofee_clear_balance, 0)) en_nofee_clear_balance,
			max(CASE WHEN nvl(tb.c_payment_method, ''1'')= ''2'' THEN abs(tb.en_first_clear_balance - nvl(tb.en_nofee_clear_balance, 0)) ELSE 0 END) en_dealer_pay_fee,
			max(tb.c_payment_method) c_payment_method,
			max(tb.C_IS_BONDCONNECT)C_IS_BONDCONNECT,
			max(tb.l_institution_code)l_institution_code,
			(CASE
				WHEN count(DISTINCT(tb.c_deal_origin)) > 1 THEN ''混合''
				ELSE max(tb.c_deal_origin)
			END) c_deal_origin,
			(CASE
				WHEN count(DISTINCT(tb.c_insider_trading)) > 1 THEN ''混合''
				ELSE max(tb.c_insider_trading)
			END) c_insider_trading
		FROM
			Tbankrealdeal Tb,
			tinstructionstock i
		WHERE
			1 = 1
			AND tb.l_Date >= 20261022
			AND tb.l_Date <= 20261022
			AND tb.l_date = i.l_date(+)
			AND tb.l_daily_instruction_no = i.l_daily_instruction_no(+)
			AND tb.c_invest_type = i.c_invest_type(+)
			AND tb.l_basecombi_id = i.l_basecombi_id(+)
			AND tb.c_entrust_direction = i.c_entrust_direction(+)
			AND tb.vc_inter_code = i.vc_inter_code(+)
			AND tb.l_index_daily_modify = i.l_index_daily_modify(+)
			AND Tb.c_Busin_Class = ''f''
			AND Tb.c_Cancel_Flag = ''0''
		GROUP BY
			Tb.l_Date,
			tb.L_OPERATOR_NO,
			Tb.l_Daily_Instruction_No,
			Tb.Vc_Inter_Code,
			Tb.c_Entrust_Direction) k
	WHERE
		1 = 1
		AND b.c_market_no = ''5''
		AND a.l_Fund_Id = d.l_Fund_Id
		AND a.l_Basecombi_Id = e.l_Combi_Id
		AND a.l_Operator_No = f.l_Operator_No(+)
		AND a.c_Entrust_Direction2 = g.c_Lemma_Item
		AND g.l_Dictionary_No = 60086
		AND a.vc_inter_code = th.vc_inter_code(+)
		AND k.l_operator_no = ok.l_operator_no(+)
		AND a.L_TRADE_RIVAL_NO = tr.L_RIVAL_ID(+)
		AND a.l_Direct_Operator = c.l_Direct_Operator(+)
		AND b.l_company_id = ti.l_issuer_id(+)
		AND a.l_fund_id = fa.l_fund_id
		AND a.Vc_Inter_Code = b.Vc_Inter_Code
		AND a.l_Date = k.l_Date
		AND a.l_Daily_Instruction_No = k.l_Daily_Instruction_No
		AND a.c_Entrust_Direction = k.c_Entrust_Direction
		AND nvl(e.c_combi_status, ''-1'') NOT IN (''2'', ''3'')
		AND a.l_date >= 20261022
		AND a.l_date <= 20261022
		AND (( (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_basecombi_id = a.l_basecombi_id
			AND TOPFUNDRIGHT.c_layer = ''3''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0 )
			OR nvl(a.l_basecombi_id,-1) = -1
				OR nvl(a.l_basecombi_id, 0) = 0 )
		AND EXISTS (
		SELECT
			1
		FROM
			toperator
		WHERE
			toperator.L_OPERATOR_NO = 1000
			AND ( instr('','' || toperator.VC_MANAGE_RIGHT || '','' , '','' || b.c_stock_type || '','')>0
				OR trim(toperator.VC_MANAGE_RIGHT) IS NULL) ) )
WHERE
	rownum <= 150000
',
    'DefaultInputProcessor',
    'DefaultOutputProcessor',
    'Y'
);

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE = 'A8-O32-bankrealdeal';
INSERT INTO ICC_COMPARE_PARAM (
    SCENE_CODE,
    FIELD_SN,
    FIELD_NAME,
    IS_SHOW_PARAM,
    SOURCE_FIELD,
    CONVERTER_CLASS,
    TARGET_FIELD
) VALUES ('A8-O32-bankrealdeal', 1, '业务日期', 'Y', 'MATCHDATE', NULL, 'L_DATE');
INSERT INTO ICC_COMPARE_PARAM (
    SCENE_CODE,
    FIELD_SN,
    FIELD_NAME,
    IS_SHOW_PARAM,
    SOURCE_FIELD,
    CONVERTER_CLASS,
    TARGET_FIELD
) VALUES ('A8-O32-bankrealdeal', 2, '产品编号', 'Y', 'PRODUCT_ID', NULL, 'L_FUND_ID');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE = 'A8-O32-bankrealdeal';
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 1, '回购天数', 'N', 'BB_DAYS', 'L_HG_DAYS', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 2, '回购利率(%)', 'N', 'BB_INTRRATE', 'EN_RATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 3, '委托方向', 'N', 'BSFLAG', 'C_ENTRUST_DIRECTION', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 4, '清算速度', 'N', 'CLEAR_SPD', 'L_SETTLE_SPEED', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 5, '到期交割日', 'N', 'DUESETT_DATE', 'L_SECOND_SETTLE_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 6, '到期清算金额', 'N', 'DUE_CLEARAMT', 'EN_SECOND_CLEAR_BALANCE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 7, '到期交割方式', 'N', 'DUE_SETTMTD', 'C_SECOND_SETTLE_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 8, '到期收益率(%)', 'N', 'DUE_YLD', 'EN_SECOND_MATURE_YIELD', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 9, '成交编号', 'N', 'EXTERNAL_SNO', 'L_SERIAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 10, '净价价格', 'N', 'FST_NETPRICE', 'EN_FIRST_NET_PRICE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 11, '首次交割方式', 'N', 'FST_SETTMTD', 'C_FIRST_SETTLE_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 12, '首次交割日', 'N', 'FST_SETT_DATE', 'L_FIRST_SETTLE_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 13, '全价价格', 'N', 'FULL_PRICE', 'EN_FIRST_FULL_PRICE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 14, '指令序号', 'N', 'INS_SNO', 'L_DAILY_INSTRUCTION_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 15, '日期', 'Y', 'MATCHDATE', 'L_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 16, '成交序号', 'Y', 'MATCHSNO', 'L_SERIAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 17, '成交金额', 'N', 'MATCH_AMT', 'EN_DEAL_BALANCE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 18, '成交数量', 'N', 'MATCH_QTY', 'L_DEAL_AMOUNT', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 19, '状态', 'N', 'MATCH_STATUS', 'C_STATUS', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 20, '基金编号', 'N', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 21, '交易对手', 'N', 'RIVAL_ID', 'L_TRADE_RIVAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-bankrealdeal', 22, '证券代码', 'N', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
