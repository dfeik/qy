-- ============================================================
-- 场内委托流水场景配置
-- 说明：本脚本初始化 场内委托流水 场景配置。
-- TARGET_DATASOURCE：O32 结果 SQL（整体以单引号包裹，内部单引号已转义为两个单引号）
-- 待补充：TARGET_RESULT_SOURCE
-- ============================================================

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE = 'A8-O32-entrustflow';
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
    'A8-O32-entrustflow',
    '场内委托流水',
    'A8',
    'DB',
    'A8',
    'select
	*
from
	(
	select
		*
	from
		(
		select
			srcTempTable.* ,
			y.ACCTING_UNIT ,
			yy.ASSET_UNIT ,
			yyyy.HOLD_UNIT ,
			y.ACCTING_UNIT_ABBR as ACCTING_UNIT_NAME ,
			yy.PROJECT_NAME as ASSET_UNIT_NAME ,
			yyyy.HOLD_UNIT_NAME
		from
			(
			select
				*
			from
				(
				select
					''1'' as qryCurFlag,
					a.ORD_DATE,
					a.PRODUCT_ID,
					a.PRODUCT_NAME,
					a.PROJECT_ID,
					a.PROJECT_NAME,
					a.MKT_CODE,
					a.SECUID,
					case
						when l.SCR_CODE is not null then l.SCR_CODE
						else a.SCR_CODE
					end as SCR_CODE,
					case
						when l.SCR_CODE is not null then l.SCR_NAME
						else a.SCR_NAME
					end as SCR_NAME,
					a.TRD_SEAT,
					a.TRD_POSITION_TYPE,
					a.BSFLAG,
					a.FNC_TOOL_CLASS,
					a.ALR_CANCEL_FLAG,
					a.ORD_PRICE,
					a.ORD_QTY,
					a.ORD_AMT,
					a.ORD_FRZ_AMT,
					a.ORD_STATUS,
					a.MATCH_QTY,
					a.MATCH_AMT,
					case
						when a.ORD_STATUS in (''4'', ''5'', ''7'', ''8'') then case
							when a.MATCH_QTY = 0 then 0
							else a.MATCH_AVGPRICE
						end
					end as MATCH_AVGPRICE,
					case
						when a.ORD_QTY = 0 then 0
						else a.MATCH_QTY / a.ORD_QTY * 100
					end as MATCH_RATIO,
					a.ORD_FEE,
					IFNULL(a.REALTIME_CLEARAMT, 0) as REALTIME_CLEARAMT,
					case
						when a.ALR_CANCEL_FLAG = ''T'' then g.USERNAME
						else ''''
					end as CANCEL_OPER_NAME,
					a.CANCEL_QTY,
					a.CANCEL_TIME,
					a.INS_SNO,
					gg.USERNAME as INS_DIRECT_OPER_NAME,
					a.INS_MOD_SNO,
					g.USERNAME as ORD_EXE_OPER,
					a.ORD_TIME,
					a.FAIR_TRD_FLAG,
					c.BLOCK_TRD_AGR_NO,
					a.REMARK,
					a.COMB_ID,
					a.COMB_NAME,
					(case
						when a.BSFLAG in (''01'', ''03'', ''05'', ''07'', ''0B'', ''0D'', ''0E'', ''0F'', ''0I'', ''0J'', ''0K'', ''0N'', ''0Q'', ''13'', ''15'', ''1I'', ''1U'', ''1W'', ''2B'', ''2C'', ''2D'', ''3B'', ''3R'', ''4B'', ''4S'', ''5B'', ''6B'', ''FB'', ''0c'', ''0h'', ''0i'') then ''B''
						when a.BSFLAG in (''02'', ''04'', ''0M'', ''0R'', ''0S'', ''0Y'', ''14'', ''1J'', ''1V'', ''1X'', ''2G'', ''3Q'', ''3S'', ''FS'', ''0a'', ''0b'', ''0g'', ''0j'') then ''S''
						else ''''
					end) as BSCOLOR,
					a.ORD_SNO,
					a.ORDERID,
					a.ORD_BATCH_NO,
					c.HDYN_BOND_INTR,
					a.MATCH_TIMES,
					a.ORD_PRICE_TYPE,
					e.ASSET_TYPE,
					a.CTDN_SEAT,
					a.BROKER_JYSORDERID,
					a.OP_SITE,
					case
						when l.SCR_CODE is not null then l.SCR_ID
						else a.SCR_ID
					end as SCR_ID,
					a.BROKER_ORDERLOCALID,
					(case
						when a.MKT_CODE in (''015'', ''016'')
							and a.BSFLAG in (''0B'') then k.REF_EXRATE_SELL_PRICE
							when a.MKT_CODE in (''015'', ''016'')
								and a.BSFLAG in (''0S'', ''0a'') then k.REF_EXRATE_BUY_PRICE
								else 1.0
							end) as RATE_PRICE,
					/* 汇率 */
					h.RIVAL_SECUID,
					c.IN_SCR_CODE,
					c.IN_SCR_NAME,
					a.CLEAR_SPD,
					a.ORD_QTY * IFNULL(e.CONVUNIT, 1) as CAL_AVG_ORD_QTY,
					a.MATCH_QTY * IFNULL(e.CONVUNIT, 1) as CAL_AVG_MATCH_QTY,
					a.ORD_SRC,
					case
						when a.BSFLAG in (''0Z'', ''0A'') then c.RIVAL_TRD_SEAT
						else ''''
					end as BLOCK_RIVAL_SEAT,
					c.RIVAL_TRD_SEAT,
					case
						when a.BSFLAG not in (''0Z'', ''0A'') then C.RIVAL_TRD_SEAT
						else ''''
					end as RIVAL_SEAT,
					/* 对手席位号 */
					case
						when a.bsflag in (''1I'', ''1J'') then case
							when a.SPECIAL_BUSI_FLAG like ''%00%'' then ''00''
							when a.SPECIAL_BUSI_FLAG like ''%01%'' then ''01''
							else ''''
						end
						else ''''
					end as RESTRICTED_FLAG,
					/** 受限股份标志 */
					a.EX_SECUID,
					a.OFFERING_TYPE,
					a.SCR_TYPE,
					j.PRODUCT_TYPE,
					a.INS_OPER
				from
					OMS_ORDERREC a
				left join OMS_INSTRUCTION b on
					a.INS_SNO = b.INS_SNO
					and a.INS_MOD_SNO = b.INS_MOD_SNO
					and a.INS_DATE = b.INS_DATE
				left join OMS_ORD_OTHERDETAIL c on
					a.ORD_SNO = c.ORD_SNO
					and a.ORD_DATE = c.ORD_DATE
				left join OMS_INSTRUCTSTOCK d on
					a.INS_SNO = d.INS_SNO
					and a.INS_MOD_SNO = d.INS_MOD_SNO
					and a.INS_DATE = d.INS_DATE
					and a.INS_SCR_SNO = d.INS_SCR_SNO
				left join OMC_STOCK e on
					a.SCR_CODE = e.SCR_CODE
					and a.MKT_CODE = e.MKT_CODE
					and a.SCR_ID = e.SCR_ID
				left join OMS_INSTRUCTION_RIVAL h on
					a.INS_SNO = h.INS_SNO
					and a.INS_MOD_SNO = h.INS_MOD_SNO
					and a.INS_DATE = h.INS_DATE
				left join (
					select
						a.ORD_SNO,
						e.SCR_CODE,
						e.SCR_NAME,
						e.SCR_ID
					from
						OMS_ORD_PLEDGE_BOND a
					left join OMC_STOCK e on
						a.SCR_CODE = e.SCR_CODE
						and a.MKT_CODE = e.MKT_CODE ) l on
					a.ORD_SNO = l.ORD_SNO
				left join KD_USERID g on
					a.ORD_EXE_OPER = g.USERID
				left join KD_USERID gg on
					a.INS_OPER = gg.USERID
				left join OMC_FUND j on
					a.PRODUCT_ID = j.PRODUCT_ID
				left join OMC_HK_EXRATE k on
					k.REF_DATA_TYPE = ''Q0402''
				where
					(''8888'' = ''8888''
						or exists (
						select
							1
						from
							omc_operbusiright oobr
						where
							oobr.oper_id in (''8888'')
								and oobr.ctrl_lv = ''2''
								and oobr.qry_flag = ''1''
								and oobr.product_id = a.product_id
								and oobr.project_id = a.project_id
								and oobr.comb_id = a.comb_id ))
					and 77 = 77
					and ((''8888'' = ''8888''
						or 9 != 9 )
					or (ORD_EXE_OPER is not null
						and ORD_EXE_OPER = ''8888''))
					and 4 = 4
					and a.ALR_CANCEL_FLAG in (''F'')
					and a.BSFLAG not in ( ''0n'' , ''0p'' ) ) b ) srcTempTable
		left join OMC_FUND x on
			srcTempTable.PRODUCT_ID = x.PRODUCT_ID
		left join OMC_ACCTNG y on
			x.ACCTING_UNIT = y.ACCTING_UNIT
		left join OMC_PROJECTACCT xx on
			srcTempTable.PROJECT_ID = xx.PROJECT_ID
		left join OMC_ASSETUNIT yy on
			xx.ASSET_UNIT = yy.ASSET_UNIT
		left join OMC_COMB xxxx on
			srcTempTable.COMB_ID = xxxx.COMB_ID
		left join OMC_HOLDUNIT yyyy on
			xxxx.HOLD_UNIT = yyyy.HOLD_UNIT ) orderTab
			where orderTab.product_id in (10701,10103,33333)
	order by
		ORD_DATE desc,
		ORD_SNO) temp
where
	937 = 937',
    'DefaultInputProcessor',
	'DefaultOutputProcessor',
	'O32',
	'DB',
	'O32',
    'SELECT
	/*+ #HINT#141# */
	nvl(tbp.en_bond_interest, 0)* a.l_entrust_amount BONDINTREST,
	d.c_asset_class C_ASSET_CLASS,
	(CASE
		WHEN a.c_busin_class = ''r''
		AND a.c_entrust_direction IN (''R'', ''S'')
THEN decode(a.C_AUTODROP_FLAG, ''1'', ''是'', ''0'', ''否'')
		ELSE ''N/A''
	END) C_AUTODROP_FLAG,
	a.c_busin_class C_BUSIN_CLASS,
	case when a.c_cancel_flag = ''0'' then ''F'' else ''T'' end as C_CANCEL_FLAG,
	a.c_DMA C_DMA,
	CASE
		WHEN a.c_entrust_direction = ''O''
		OR a.c_entrust_direction IN (''11'', ''12'', ''13'') THEN ''00''
		WHEN a.c_entrust_direction IN (''P'', ''p'')
		OR (a.c_entrust_direction = ''C''
		AND a.c_market_no = ''6'') THEN ''03''
		WHEN a.c_entrust_direction IN (''Q'', ''q'') THEN ''04''
		WHEN a.c_entrust_direction = ''D''
		OR (a.c_entrust_direction = ''r''
		AND a.c_market_no IN (''1'', ''2'')) THEN ''05''
		WHEN a.c_entrust_direction = ''z'' THEN ''06''
		WHEN a.c_entrust_direction = ''33'' THEN ''07''
		WHEN a.c_entrust_direction = ''34'' THEN ''08''
		WHEN a.c_entrust_direction = ''1'' THEN ''0B''
		WHEN a.c_entrust_direction = ''2'' THEN ''0S''
		WHEN a.c_entrust_direction = ''C''
		AND a.c_market_no = ''5'' THEN ''2B''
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
		WHEN a.c_entrust_direction = ''V''
		AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1U''
		WHEN a.c_entrust_direction = ''Y''
		AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1V''
		WHEN a.c_entrust_direction = ''X''
		AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1W''
		WHEN a.c_entrust_direction = ''W''
		AND a.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1X''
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
		WHEN a.c_entrust_direction = ''V''
		AND a.c_market_no IN (''1'', ''2'') THEN ''7A''
		WHEN a.c_entrust_direction = ''Y''
		AND a.c_market_no IN (''1'', ''2'') THEN ''7B''
		WHEN a.c_entrust_direction = ''X''
		AND a.c_market_no IN (''1'', ''2'') THEN ''7C''
		WHEN a.c_entrust_direction = ''W''
		AND a.c_market_no IN (''1'', ''2'') THEN ''7D''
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
	END C_ENTRUST_DIRECTION,
	CASE a.c_entrust_status
		when ''1'' then ''0''
		when ''2'' then ''Z''
		when ''3'' then ''1''
		when ''4'' then ''2''
		when ''5'' then ''9''
		when ''6'' then ''7''
		when ''7'' then ''8''
		when ''8'' then ''5''
		when ''9'' then ''6''
		when ''F'' then ''6''
		when ''a'' then ''3''
		when ''B'' then ''3''
		ELSE ''''
	END C_ENTRUST_STATUS,
	a.c_fair_flag C_FAIR_FLAG,
	''0'' || a.c_invest_type C_INVEST_TYPE,
	'' '' C_IS_INTERCONNECTION,
	a.c_launch_flag C_LAUNCH_FLAG,
	a.C_NICKED C_NICKED,
	nvl(wx.vc_price_name, ''限价'') C_PRICE_TYPE,
	a.c_price_type C_PRICE_TYPE_A,
	a.C_REFFARE_TYPE C_REFFARE_TYPE,
	'' '' C_RIVAL_MARKET,
	'' '' C_SELF_MARKET,
	a.C_SETTLE_TYPE C_SETTLE_TYPE,
	nvl(a.c_special_flag, 0) C_SPECIAL_FLAG,
	'' '' C_STOCK_PROPERTY,
	a.c_trade_option C_TRADE_OPTION,
	sysdate D_DATETIME,
	round(decode(a.l_entrust_amount, 0, 0, a.l_busin_amount / a.l_entrust_amount) * 100, 4) ENTRUST_BUSIN_RATIO,
	(CASE
		WHEN a.c_entrust_direction IN (''P'', ''Q'') THEN nvl(tr.EN_TOTAL_DEAL_BALANCE, 0)
		ELSE a.en_busin_balance
	END) EN_BUSIN_BALANCE,
	(CASE
		WHEN a.c_entrust_direction IN (''P'', ''Q'') THEN nvl(tr.EN_TOTAL_DEAL_BALANCE, 0)
		ELSE a.en_busin_balance
	END * sf_currency_rate(a.l_date, d.VC_TRADE_CURRENCY_NO, e.vc_currency_no, e.l_fund_id, e.l_set_no)) EN_BUSIN_BALANCE_BB,
	decode(a.l_busin_amount, 0, 0,
     (CASE WHEN d.c_asset_class = ''5'' OR d.c_stock_type = ''8''
       THEN a.EN_ENTRUST_PRICE
       WHEN a.c_entrust_direction IN (''l'', ''M'', ''98'', ''2p'', ''2q'', ''2r'')
       THEN a.EN_AVG_DEAL_PRICE
       ELSE (CASE WHEN a.c_entrust_direction IN (''P'', ''Q'') THEN nvl(tr.EN_TOTAL_DEAL_BALANCE, 0) ELSE a.en_busin_balance END) / a.l_busin_amount END)) /
       decode(d.c_asset_class, ''a'', o.l_multiplier_unit, nvl(tf.l_multiple, 1)) EN_DEAL_AVG_PRICE,
	CASE
		WHEN a.c_entrust_direction IN (''5'', ''6'', ''7'', ''8'') THEN
            a.l_entrust_amount * 100
		ELSE
            a.en_balance
	END EN_ENTRUST_BALANCE,
	(CASE
		WHEN a.c_entrust_direction IN (''u'', ''t'') THEN
      a.l_entrust_amount * (CASE
			WHEN d.c_asset_class = ''3'' THEN tbp.en_curr_face_price
			WHEN d.c_asset_class = ''4'' THEN 1
			ELSE 100
		END )
		ELSE a.en_balance
	END) * sf_currency_rate(a.l_date, d.VC_TRADE_CURRENCY_NO, e.vc_currency_no, e.l_fund_id, e.l_set_no) EN_ENTRUST_BALANCE_BB,
	(CASE
		WHEN a.C_ENTRUST_DIRECTION IN (''u'', ''t'') THEN
           (CASE
			WHEN d.c_asset_class = ''3'' THEN tbp.en_curr_face_price
			WHEN d.c_asset_class = ''4'' THEN 1
			ELSE 100
		END )
		ELSE a.en_entrust_price
	END) EN_ENTRUST_PRICE,
	decode(m.en_fund_value, 0, 0,(
     CASE WHEN a.c_entrust_direction IN (''u'', ''t'') THEN a.l_entrust_amount *
        (CASE WHEN d.c_asset_class = ''3'' THEN tbp.en_curr_face_price WHEN d.c_asset_class = ''4'' THEN 1 ELSE 100 END )
      ELSE a.en_balance
     END * sf_currency_rate(a.l_date, d.VC_TRADE_CURRENCY_NO, e.vc_currency_no, e.l_fund_id, e.l_set_no)) / m.en_fund_value) * 100 EN_ENTRUT_RATIO,
	nvl(a.EN_FROZEN_FEE, 0) EN_FROZEN_FEE,
	a.EN_HIGH_LIMIT_PRICE EN_HIGH_LIMIT_PRICE,
	a.EN_LOW_LIMIT_PRICE EN_LOW_LIMIT_PRICE,
	a.EN_MIN_VOLUME EN_MIN_VOLUME,
	a.en_prebuy_frozen_balance EN_PREBUY_FROZEN_BALANCE,
	nvl(a.EN_REFOCCUPED_RATE, 0) * 100 EN_REFOCCUPED_RATE,
	nvl(a.EN_REFPREEND_RATE, 0) * 100 EN_REFPREEND_RATE,
	nvl(a.EN_REFUSED_RATE, 0) * 100 EN_REFUSED_RATE,
	nvl(tbp.en_year_rate, 0) EN_YEAR_RATE,
	nvl(tbp.en_face_price, 0)* a.l_entrust_amount FACE_BALANCE,
	tins.L_ADVISE_ID L_ADVISE_ID,
	0 L_AFFILIATION_MODIFY_DATE,
	'' '' L_AFFILIATION_MODIFY_STATUS,
	0 L_AFFILIATION_MODIFY_TIME,
	a.l_asset_id L_ASSET_ID,
	a.l_batch_serial_no L_BATCH_SERIAL_NO,
	a.L_BID_DEAL_TYPE L_BID_DEAL_TYPE,
	a.l_busin_amount L_BUSIN_AMOUNT,
	a.l_busin_times L_BUSIN_TIMES,
	a.l_cancel_amount L_CANCEL_AMOUNT,
	CASE WHEN a.l_daily_instruction_no = 0 THEN 0 else a.l_date * 1000000 + 100000 + a.l_daily_instruction_no end L_DAILY_INSTRUCTION_NO,
	to_char(a.l_date) L_DATE,
	0 L_DEADLINE_DAYS,
	a.l_entrust_amount L_ENTRUST_AMOUNT,
	a.l_entrust_serial_no L_ENTRUST_SERIAL_NO,
	a.l_entrust_time L_ENTRUST_TIME,
	nvl(a.L_EXTSYSTEM_ID, 0) L_EXTSYSTEM_ID,
	a.l_fund_id L_FUND_ID,
	a.l_index_daily_modify L_INDEX_DAILY_MODIFY,
	a.L_INSTANCE_ID L_INSTANCE_ID,
	a.L_NATURAL_DAY L_NATURAL_DAY,
	g.vc_operator_name L_OPERATOR_NO,
	a.L_ORG_CONFIRM_NO L_ORG_CONFIRM_NO,
	a.L_REPORT_SERIAL_NO L_REPORT_SERIAL_NO,
	a.l_report_time L_REPORT_TIME,
	a.L_SETTLE_SPEED L_SETTLE_SPEED,
	DECODE(a.c_market_no, ''7'', DECODE(a.c_invest_type, ''a'', ''0'', ''b'', ''1'', ''c'', ''2'', ''''), ''0'') TRD_POSITION_TYPE,
	a.vc_algo_ordid VC_ALGO_ORDID,
	h.vc_asset_name VC_ASSET_NAME,
	h.vc_asset_no VC_ASSET_NO,
	d.vc_bloomberg_code VC_BLOOMBERG_CODE,
	tse.VC_BRANCH_NAME VC_BRANCH_NAME,
	decode(nvl(a.vc_broker_no, ''0''), ''0'', tb.vc_broker_name, l.vc_broker_name) VC_BROKER_NAME,
	'' '' VC_BUSIN_FLAG_NO,
	h.VC_CAPITAL_ACCOUNT_QH VC_CAPITAL_ACCOUNT_QH,
	b.vc_combi_name VC_COMBI_NAME,
	b.vc_combi_no VC_COMBI_NO,
	a.Vc_Confirm_No VC_CONFIRM_NO,
	ci.vc_currency_name VC_CURRENCY_NAME,
	e.vc_currency_no VC_CURRENCY_NO_BB,
	d.vc_cusip_code VC_CUSIP_CODE,
	a.VC_ENGAGED_NO VC_ENGAGED_NO,
	c.vc_entrustdir_name VC_ENTRUSTDIR_NAME,
	e.vc_fund_code VC_FUND_CODE,
	e.vc_fund_name VC_FUND_NAME,
	'' '' VC_GROUPTYPE_NAME,
	'' '' VC_GROUP_NAME,
	d.vc_international_code VC_INTERNATIONAL_CODE,
	a.VC_IP_ADDRESS VC_IP_ADDRESS,
	tfk.VC_KIND_NAME VC_KIND_NAME,
	'' '' VC_LABEL_FULL_NAME,
	a.VC_MAC VC_MAC,
	a.c_market_no VC_MARKET_NAME,
	d.vc_mixed_type VC_MIXED_TYPE,
	a.vc_report_code VC_REPORT_CODE,
	c.vc_report_direction VC_REPORT_DIRECTION,
	a.VC_REPORT_REFID VC_REPORT_REFID,
	a.vc_report_seat VC_REPORT_SEAT,
	a.vc_seat_id VC_SEAT_ID,
	a.VC_REPORT_SERIAL_NO_BRANCH VC_REPORT_SERIAL_NO_BRANCH,
	a.vc_revoke_cause VC_REVOKE_CAUSE,
	d.vc_ric_code VC_RIC_CODE,
	(
	SELECT
		max(m.vc_name) vc_rival_name
	FROM
		ttraderival m
	WHERE
		a.L_RIVAL_ID = m.l_rival_id) VC_RIVAL_NAME,
	a.VC_RIVAL_SEAT VC_RIVAL_SEAT,
	d.vc_sedol_code VC_SEDOL_CODE,
	a.vc_stockholder_id VC_STOCKHOLDER_ID,
	d.vc_stock_name VC_STOCK_NAME,
	'' '' VC_TERMINALINFO_EXTEND,
	'' '' VC_THIRD_REFF,
	a.vc_third_reff VC_THIRD_REFF_NEW,
	a.VC_VALID_TYPE VC_VALID_TYPE,
	a.VC_VOLSERIAL_NO VC_VOLSERIAL_NO,
	a.l_basecombi_id l_basecombi_id
FROM
	TENTRUSTS a ,
	TFUTURESINFO tf,
	TBONDPROPERTY tbp,
	TCOMBI b,
	TENTRUSTDIRECTION c,
	tentrustdirectiondetail wx,
	tstockinfo d,
	TFUNDINFO e,
	TOPERATOR g,
	tasset h,
	tbroker l,
	vfundasset m,
	toptionproperty o,
	(
	SELECT
		c_lemma_item,
		vc_item_name
	FROM
		tdictionary
	WHERE
		l_dictionary_no = 40102
		AND c_lemma_item <> ''!'') f,
	tseat s,
	tbroker tb,
	(
	SELECT
		c_lemma_item,
		vc_item_name
	FROM
		tdictionary
	WHERE
		l_dictionary_no = 40351) d2,
	tcurrencyinfo ci,
	TFUTUREKIND tfk,
	TINSTRUCTION tins,
	TSECURITIESBRANCH tse,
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
			taffstockbusiness a
                                    ) tt
	GROUP BY
		tt.l_instr_date,
		tt.l_daily_instruction_no,
		tt.l_index_daily_modify,
		tt.l_stock_serial_no) taffs,
	(
	SELECT
		sum(te.en_deal_balance) en_total_deal_balance,
		te.C_ENTRUST_DIRECTION,
		L_REPORT_ID l_report_serial_no,
		l_entrust_serial_no,
		l_date,
		l_fund_id,
		l_basecombi_id
	FROM
		tetfrealdeal te
	GROUP BY
		l_entrust_serial_no,
		L_REPORT_ID,
		l_date,
		l_fund_id,
		l_basecombi_id,
		C_ENTRUST_DIRECTION) tr,
	tlabelinfo tlab,
	tinstructionstock tinsstk
WHERE
	1 = 1
	AND a.vc_inter_code = tf.vc_inter_code(+)
	AND d.l_date = tbp.l_date(+)
	AND d.vc_inter_code = tbp.vc_inter_code(+)
	AND a.l_basecombi_id = b.l_combi_id
	AND a.c_entrust_direction = c.c_entrust_direction
	AND a.c_market_no = c.c_market_no
	AND a.c_market_no = wx.c_market_no(+)
	AND a.c_entrust_direction = wx.c_entrust_direction(+)
	AND a.c_price_type = wx.c_price_type(+)
	AND a.c_market_no = d.c_market_no(+)
	AND a.vc_report_code = d.vc_report_code(+)
	AND a.l_fund_id = e.l_fund_id
	AND a.l_operator_no = g.l_operator_no
	AND a.l_asset_id = h.l_asset_id
	AND a.vc_broker_no = l.vc_broker_no(+)
	AND a.l_fund_id = m.l_fund_id(+)
	AND a.vc_inter_code = o.vc_inter_code(+)
	AND a.c_entrust_status = f.c_lemma_item(+)
	AND a.VC_REPORT_SEAT = s.vc_seat_id(+)
	AND a.C_MARKET_NO = s.c_market_no(+)
	AND s.vc_company_no = tb.vc_broker_no(+)
	AND a.c_invest_type = d2.c_lemma_item(+)
	AND d.VC_TRADE_CURRENCY_NO = ci.vc_currency_no(+)
	AND tf.l_kind_no = tfk.l_kind_no(+)
	AND a.L_DAILY_INSTRUCTION_NO = tins.L_DAILY_INSTRUCTION_NO(+)
	AND a.L_INDEX_DAILY_MODIFY = tins.L_INDEX_DAILY_MODIFY(+)
	AND h.L_SECURITIES_BRANCH_QH = tse.L_SERIAL_NO (+)
	AND tse.L_SERIAL_NO(+)<> 0
	AND tinsstk.l_daily_instruction_no = taffs.l_daily_instruction_no(+)
	AND tinsstk.l_index_daily_modify = taffs.l_index_daily_modify(+)
	AND tinsstk.l_stock_serial_no = taffs.l_stock_serial_no(+)
	AND tinsstk.l_date = taffs.l_instr_date(+)
	AND a.l_entrust_serial_no = tr.l_entrust_serial_no(+)
	AND a.l_report_serial_no = tr.l_report_serial_no(+)
	AND a.l_date = tr.l_date(+)
	AND a.l_fund_id = tr.l_fund_id(+)
	AND a.l_basecombi_id = tr.l_basecombi_id(+)
	AND tlab.l_serial_no(+)= tinsstk.L_AFFILIATION
	AND a.l_date = tinsstk.l_date(+)
	AND a.l_daily_instruction_no = tinsstk.l_daily_instruction_no(+)
	AND a.l_index_daily_modify = tinsstk.l_index_daily_modify(+)
	AND a.l_basecombi_id = tinsstk.l_basecombi_id(+)
	AND a.c_entrust_direction = tinsstk.c_entrust_direction(+)
	AND a.c_invest_type = tinsstk.c_invest_type(+)
	AND tinsstk.c_amount_balance_flag(+) IN (''1'', ''2'', ''0'')
	AND a.vc_inter_code = tinsstk.vc_inter_code(+)
	AND b.c_combi_status NOT IN (''2'', ''3'')
	AND a.c_cancel_flag IN (''0'')
	AND NOT ((a.c_market_no = ''2''
		AND a.c_busin_class = ''q''
		AND a.l_entrust_amount = 0)
	OR (a.c_market_no = ''1''
		AND a.VC_STOCKHOLDER_ID = ''105''
		AND a.L_ENTRUST_AMOUNT = 0))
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
	AND rownum <= 150000 and a.l_fund_id in (10701,10103,33333)
ORDER BY
	a.l_entrust_serial_no DESC
',
    'DefaultInputProcessor',
    'DefaultOutputProcessor',
    'Y'
);


DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-entrustflow');


DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE = 'A8-O32-entrustflow';
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 1, '撤单标志', 'N', 'ALR_CANCEL_FLAG', 'c_cancel_flag', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 2, '约定号', 'N', 'BLOCK_TRD_AGR_NO', 'vc_engaged_no', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 3, '买卖方向', 'N', 'BSFLAG', 'c_entrust_direction', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 4, '撤单数量', 'N', 'CANCEL_QTY', 'l_cancel_amount', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 5, '清算速度', 'N', 'CLEAR_SPD', 'l_settle_speed', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 6, '组合编号', 'N', 'COMB_ID', 'l_basecombi_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 7, '托管席位', 'N', 'CTDN_SEAT', 'vc_seat_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 8, '公平交易', 'N', 'FAIR_TRD_FLAG', 'c_fair_flag', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 9, '投资类型', 'N', 'FNC_TOOL_CLASS', 'c_invest_type', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 10, '指令序号', 'N', 'INS_SNO', 'l_daily_instruction_no', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 11, '成交金额', 'N', 'MATCH_AMT', 'en_busin_balance', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 12, '成交数量', 'N', 'MATCH_QTY', 'l_busin_amount', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 13, '委托金额', 'N', 'ORD_AMT', 'en_entrust_balance', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 14, '委托日期', 'Y', 'ORD_DATE', 'l_date', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 15, '委托价格', 'N', 'ORD_PRICE', 'en_entrust_price', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 16, '委托数量', 'N', 'ORD_QTY', 'l_entrust_amount', '2', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 17, '委托号', 'Y', 'ORD_SNO', 'L_ENTRUST_SERIAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 18, '委托状态', 'N', 'ORD_STATUS', 'c_entrust_status', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 19, '产品编号', 'N', 'PRODUCT_ID', 'l_fund_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 20, '资产单元编号', 'N', 'PROJECT_ID', 'l_asset_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 21, '证券代码', 'N', 'SCR_CODE', 'vc_report_code', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 22, '股东代码', 'N', 'SECUID', 'vc_stockholder_id', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 23, '投保标志', 'N', 'TRD_POSITION_TYPE', 'trd_position_type', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-entrustflow', 24, '报盘席位', 'N', 'TRD_SEAT', 'vc_report_seat', NULL, 'MKT_CODE=="003"?"SEAT5":(MKT_CODE=="004"?"SEAT6":(MKT_CODE=="007"?"SEAT7":TRD_SEAT))', NULL);