-- ============================================================
-- MySQL 版本（由 Oracle 版本自动转换）
-- 原文件: cmp_1_compare_scene_config_A8-O32-outconfirm.sql
-- 转换内容:
--   1. TO_CLOB(q'[...]') -> MySQL 字符串 / CONCAT()
--   2. 元数据表(ICC_COMPARE_*)添加前缀: 
--   3. A8业务表(OMS_/OMC_开头)添加前缀: 
--   4. O32业务表保持不变（Oracle库执行）
-- 编码: UTF-8
-- ============================================================

-- ICC 数据迁移核对工具：O32/A8 场景配置脚本
-- 说明：本脚本初始化 场外成交确认查询 场景配置。

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-outconfirm');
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
      'A8-O32-outconfirm',
      '场外成交确认查询',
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
			a.MATCHDATE,
			a.PRODUCT_ID,
			i.PRODUCT_NAME,
			a.PROJECT_ID,
			j.PROJECT_NAME,
			a.COMB_ID,
			k.COMB_NAME,
			a.SCR_CODE,
			a.SCR_NAME,
			d.SCR_TYPE,
			a.BSFLAG,
			a.SECUID,
			a.BUSI_CLASS,
			e.BUSI_PROCESS_CLASS,
			a.BUSI_TYPE,
			a.INS_SNO,
			a.INS_MOD_SNO,
			a.MATCHSNO,
			a.MATCH_TIME,
			a.DEAL_STATUS,
			a.MATCH_STATUS,
			a.MATCH_QTY,
			a.MATCH_PRICE,
			a.MATCH_AMT,
			a.FEE_SXF,
			a.FEE_SXF_RATE,
			case
				when a.RIVAL_PROJECT_ID is null
				or a.RIVAL_PROJECT_ID = ''0'' then '' ''
				else i.PRODUCT_NAME
			end as RIVAL_PRODUCT,
			g.PROJECT_NAME as RIVAL_PROJECT,
			h.COMB_NAME as RIVAL_COMB,
			a.RIVAL_FUNDACCT,
			a.RIVAL_SECUID,
			f.SCR_CODE as RIVAL_SCR_CODE,
			f.SCR_NAME as RIVAL_SCR_NAME,
			f.SCR_ID as RIVAL_SCR_ID,
			case
				when a.RIVAL_SCR_CODE is not null
				and (a.RIVAL_MKT_CODE = '' ''
				or a.RIVAL_MKT_CODE is null) then a.MKT_CODE
				else a.RIVAL_MKT_CODE
			end as RIVAL_MKT_CODE,
			a.RIVAL_REG_ORG,
			a.APPAMT,
			a.MARGIN,
			a.TRD_MARGIN_RATE,
			a.PAY_DATE,
			case
				when a.SPECIAL_BUSI_FLAG = ''20'' then ''20''
				when a.SPECIAL_BUSI_FLAG = ''21'' then ''21''
				else ''0''
			end as LARGE_REDEEM_FLAG,
			case
				when a.CONTRACT_CODE is null
				or a.CONTRACT_CODE = '' ''
				or a.CONTRACT_CODE = ''0'' then '' ''
				else a.CONTRACT_CODE
			end as DRAW_DEPOSIT_ID,
			case
				when a.SPECIAL_BUSI_FLAG = ''33'' then ''0''
				when a.SPECIAL_BUSI_FLAG = ''34'' then ''1''
				else ''''
			end as DIVIDEND_TYPE,
			a.RIVAL_SEAT,
			case
				when a.RIVAL_ID is null
				or a.RIVAL_ID = ''0'' then '' ''
				else TO_CHAR(a.RIVAL_ID)
			end as RIVAL_ID,
			a.EXEC_SNO,
			a.REG_ORG,
			a.OPER_ID,
			a.REMARK,
			a.FNC_TOOL_CLASS,
			a.FUNDACCT as FUND_ACCT,
			a.SCR_ID,
			a.CTDN_SEAT,
			a.MKT_CODE,
			a.TRD_POSITION_DIRECT
		from
			OMS_OTC_MATCH_CONFIRM a
		left join OMC_STOCK d on
			a.SCR_CODE = d.SCR_CODE
			and a.MKT_CODE = d.MKT_CODE
		left join OMC_OUTBUSICONFIG e on
			a.BUSI_TYPE = e.BUSI_TYPE
			and a.MKT_CODE = e.MKT_CODE
			and a.BSFLAG = e.BSFLAG
		left join OMC_STOCK f on
			a.RIVAL_SCR_CODE = f.SCR_CODE
			and f.MKT_CODE = ( case
				when a.RIVAL_MKT_CODE = '' ''
					or a.RIVAL_MKT_CODE is null then a.MKT_CODE
					else a.RIVAL_MKT_CODE
				end )
		left join OMC_PROJECTACCT g on
			a.RIVAL_PROJECT_ID = g.PROJECT_ID
		left join OMC_COMB h on
			a.RIVAL_COMB_ID = h.COMB_ID
		left join OMC_FUND i on
			a.PRODUCT_ID = i.PRODUCT_ID
		left join OMC_PROJECTACCT j on
			a.PROJECT_ID = j.PROJECT_ID
		left join OMC_COMB k on
			a.COMB_ID = k.COMB_ID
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
			and a.MATCHDATE >= (select SYS_DATE from OMC_SYSCONFIG)
			and a.MATCHDATE <= (select SYS_DATE from OMC_SYSCONFIG)) orderTab
	order by
		MATCHDATE desc,
		MATCHSNO) temp
where
	937 = 937',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      'SELECT
	/*+ #HINT#0# */
	j.c_advance_limit_flag C_ADVANCE_LIMIT_FLAG,
	a.c_busin_class C_BUSIN_CLASS,
	(CASE 
		WHEN a.c_busin_pro_type = ''1'' THEN ''0''
		WHEN a.c_busin_pro_type = ''2'' THEN ''1''
		WHEN a.c_busin_pro_type = ''3'' THEN ''2''
		WHEN a.c_busin_pro_type = ''4'' THEN ''3''
		WHEN a.c_busin_pro_type = ''5'' THEN ''4''
	END) C_BUSIN_PRO_TYPE,
	nvl(a.c_cash_influence, ''0'') C_CASH_INFLUENCE,
	a.c_deal_status C_DEAL_STATUS,
	'' '' C_DERIVATIVES_TYPE,
	a.c_exceed_flag C_EXCEED_FLAG,
	'' '' C_FEE_DEAL_TYPE,
	a.c_invest_type C_INVEST_TYPE,
	a.c_settle_type C_SETTLE_TYPE,
	a.c_status C_STATUS,
	a.en_amount EN_AMOUNT,
	(CASE
		WHEN a.c_busin_class = ''C''
		AND c.c_stock_type = ''k''
		AND sii.C_BID_TARGET = ''1'' THEN a.en_amount * c.EN_FACE_VALUES
		ELSE a.en_balance
	END) EN_BALANCE,
	decode(c.c_asset_class, ''3'', 100 * sf_get_bond_yield(a.l_date, a.vc_inter_code, a.en_price - m.en_bond_interest, 0, ''1'', ''1'')) EN_BOND_YIELD,
	a.en_cbalance EN_CBALANCE,
	a.en_fee EN_FEE,
	a.en_fee_ratio EN_FEE_RATIO,
	a.en_interest EN_INTEREST,
	j.en_interest + j.en_total_interest EN_INTEREST2,
	a.en_price EN_PRICE,
	a.EN_PROFIT_RATIO * 100 EN_PROFIT_RATIO,
	j.en_rate * 100 EN_RATE,
	a.en_warrant_amount EN_WARRANT_AMOUNT,
	j.l_begin_date L_BEGIN_DATE,
	to_char(a.l_confirm_date) L_CONFIRM_DATE,
	a.l_confirm_no L_CONFIRM_NO,
	CASE WHEN a.l_daily_instruction_no = 0 THEN 0 ELSE a.l_date * 1000000 + 100000 + a.l_daily_instruction_no end L_DAILY_INSTRUCTION_NO,
	to_char(a.l_date) L_DATE,
	to_char(a.l_deal_date) L_DEAL_DATE,
	j.l_end_date L_END_DATE,
	to_char(a.L_END_DATE) L_END_DATE_OUT,
	a.l_execconfirm_no L_EXECCONFIRM_NO,
	a.l_fund_id L_FUND_ID,
	a.l_index_daily_modify - 1 AS L_INDEX_DAILY_MODIFY,
	c.vc_mother_company_ids L_MOTHER_COMPANY_ID,
	a.l_settle_date L_SETTLE_DATE,
	a.l_time L_TIME,
	k.vc_bank_name VC_BANK_NAME,
	c.vc_bloomberg_code VC_BLOOMBERG_CODE,
	h.vc_busin_caption VC_BUSIN_CAPTION,
	CASE
		WHEN a.l_busin_flag = 22066 THEN ''xtsgzq''
		WHEN a.l_busin_flag = 22067 THEN ''xtsgzq''
		WHEN a.l_busin_flag = 22409 THEN ''xtsgzq''
		WHEN a.l_busin_flag = 22410 THEN ''xtsgzq''
		WHEN a.l_busin_flag = 22411 THEN ''xtsgzq''
		WHEN a.l_busin_flag = 40227 THEN ''ckcr''
		WHEN a.l_busin_flag = 40223 THEN ''ckzq''
		WHEN a.l_busin_flag = 40224 THEN ''ckzq''
		WHEN a.l_busin_flag = 40321 THEN ''fxmrqr''
		WHEN a.l_busin_flag = 40335 THEN ''fxmrqr''
		WHEN a.l_busin_flag = 41501 THEN ''sgqr_new''
		WHEN a.l_busin_flag = 41507 THEN ''zqbj''
		WHEN a.l_busin_flag = 41521 THEN ''sgzq''
		WHEN a.l_busin_flag = 41522 THEN ''sghk''
		WHEN a.l_busin_flag = 41534 THEN ''ksg1''
		WHEN a.l_busin_flag = 41535 THEN ''sgzq''
		WHEN a.l_busin_flag = 41536 THEN ''sghk''
		WHEN a.l_busin_flag = 41541 THEN ''ksh1''
		WHEN a.l_busin_flag = 41542 THEN ''ksh0''
		WHEN a.l_busin_flag = 72121 THEN ''kscztgc''
		WHEN a.l_busin_flag = 72122 THEN ''kscztgr''
		WHEN a.l_busin_flag = 72123 THEN ''kscztgc''
		WHEN a.l_busin_flag = 72832 THEN ''ckzq''
		WHEN a.l_busin_flag = 73171 THEN ''sgqr_new''
		WHEN a.l_busin_flag = 73173 THEN ''sgzq''
		WHEN a.l_busin_flag = 73174 THEN ''sghk''
		ELSE '' ''
	END AS L_BUSIN_FLAG,
	d.vc_combi_name VC_COMBI_NAME,
	d.vc_combi_no VC_COMBI_NO,
	a.l_basecombi_id L_BASECOMBI_ID,
	c.vc_cusip_code VC_CUSIP_CODE,
	'' '' VC_DAIX_ORG,
	i.vc_operator_name VC_DIRECT_NAME,
	f.vc_entrustdir_name VC_ENTRUSTDIR_NAME,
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
	END c_entrust_direction,
	b.vc_fund_code VC_FUND_CODE,
	'' '' VC_FUND_MANAGERS,
	b.vc_fund_name VC_FUND_NAME,
	c.vc_international_code VC_INTERNATIONAL_CODE,
	a.vc_in_intercode VC_IN_REPORT_CODE,
	a.vc_in_intercode VC_IN_STOCK_NAME,
	iss.vc_issuer_name VC_ISSUER_NAME,
	e.vc_market_name VC_MARKET_NAME,
	(CASE
		WHEN a.c_market_no = ''1'' THEN ''1''
		WHEN a.c_market_no = ''2'' THEN ''2''
		WHEN a.c_market_no = ''5'' THEN ''3''
		WHEN a.c_market_no = ''6'' THEN ''4''
		WHEN a.c_market_no = ''7'' THEN ''7''
		WHEN a.c_market_no = ''j'' THEN ''6''
		WHEN a.c_market_no = ''n'' THEN ''15''
		WHEN a.c_market_no = ''r'' THEN ''18''
		WHEN a.c_market_no = ''o'' THEN ''16''
		WHEN a.c_market_no = ''z'' THEN ''8''
	END) C_MARKET_NO,
	nvl(k.vc_bank_name, g.vc_name) VC_NAME,
	a.L_RIVAL_ID L_RIVAL_ID,
	to_char(a.l_operator_no) VC_OPERATOR_NAME,
	j.vc_place VC_PLACE,
	a.vc_remark VC_REMARK,
	c.vc_report_code VC_REPORT_CODE,
	c.vc_ric_code VC_RIC_CODE,
	a.vc_seat_id VC_SEAT_ID,
	c.vc_sedol_code VC_SEDOL_CODE,
	a.vc_stockholder_id VC_STOCKHOLDER_ID,
	c.vc_stock_name VC_STOCK_NAME,
	'' '' VC_SUMMARY,
	c.Vc_Trade_Currency_No VC_TRADE_CURRENCY_NO,
	a.vc_attached_warrant_code VC_WARRANT_CODE,
	to_char(a.l_warrant_combi) VC_WARRANT_IN_COMBINAME,
	CASE
		WHEN a.l_in_combi_id = 0 THEN ''''
		ELSE TO_CHAR(a.l_in_combi_id)
	END AS L_IN_COMBI_ID,
	to_char(a.l_warrant_combi) VC_WARRANT_IN_COMBINO,
	a.vc_attached_warrant_code VC_WARRANT_NAME
FROM
	TOutConfirm a ,
	TSTOCKINFO c,
	tbondproperty m,
	TFUNDINFO b,
	TCOMBI d,
	tmarketinfo e,
	tentrustdirection f,
	TTradeRival g,
	tbusinflag h,
	toperator i,
	tbankinfo k,
	TSTOCKISSUEINFO sii,
	TISSUER iss,
	tinvestfundinfo tifi,
	tdepositreceipt j
WHERE
	1 = 1
	AND (a.c_busin_pro_type <> ''1''
		OR a.c_busin_class <> ''B'')
	AND a.vc_inter_code = c.vc_inter_code
	AND a.vc_inter_code = m.vc_inter_code(+)
	AND a.l_fund_id = b.l_fund_id
	AND a.l_basecombi_id = d.l_combi_id
	AND c.c_market_no = e.c_market_no
	AND c.c_market_no = f.c_market_no
	AND a.c_entrust_direction = f.c_entrust_direction
	AND a.L_RIVAL_ID = g.L_RIVAL_ID(+)
	AND a.l_busin_flag = h.l_busin_flag(+)
	AND a.l_direct_operator = i.l_operator_no(+)
	AND j.l_bank = k.l_bank_no(+)
	AND a.vc_inter_code = sii.vc_inter_code(+)
	AND c.L_COMPANY_ID = iss.l_issuer_id(+)
	AND c.l_date = iss.l_date(+)
	AND tifi.vc_inter_code(+)= a.vc_inter_code
	AND decode(nvl(a.L_OLD_CONFIRM_NO, 0), 0, a.l_confirm_no, a.L_OLD_CONFIRM_NO)= j.l_confirm_no(+)
	AND a.l_date = j.l_date(+)
	AND b.c_fund_status NOT IN (''4'', ''5'', ''6'')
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
	AND rownum <= 150000
ORDER BY
	a.l_date,
	a.l_fund_id,
	a.l_basecombi_id,
	a.vc_inter_code,
	a.C_ENTRUST_DIRECTION,
	a.EN_AMOUNT,
	a.EN_PRICE
',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-outconfirm');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-outconfirm', 1, '成交序号', 'Y', 'MATCHSNO', NULL, 'L_CONFIRM_NO');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-outconfirm', 2, '交易日期', 'Y', 'MATCHDATE', NULL, 'L_DATE');
-- INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-outconfirm', 3, '资产单元', 'Y', 'project_id', NULL, 'L_ASSET_ID');
-- INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-outconfirm', 4, '投资组合', 'Y', 'comb_id', NULL, 'L_BASECOMBI_ID');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-outconfirm');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 1, '交易日期', 'Y', 'MATCHDATE', 'L_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 2, '成交序号', 'Y', 'MATCHSNO', 'L_CONFIRM_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 3, '买卖方向', 'N', 'BSFLAG', 'C_ENTRUST_DIRECTION', NULL, NULL, NULL);

INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 4, '业务过程分类', 'N', 'BUSI_PROCESS_CLASS', 'C_BUSIN_PRO_TYPE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 5, '业务类别', 'N', 'BUSI_TYPE', 'L_BUSIN_FLAG', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 6, '组合编号', 'N', 'COMB_ID', 'L_BASECOMBI_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 7, '托管席位', 'N', 'CTDN_SEAT', 'VC_SEAT_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 8, '处理状态', 'N', 'DEAL_STATUS', 'C_DEAL_STATUS', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 9, '执行确认编号', 'N', 'EXEC_SNO', 'L_EXECCONFIRM_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 10, '指令修改序号', 'N', 'INS_MOD_SNO', 'L_INDEX_DAILY_MODIFY', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 11, '指令序号', 'N', 'INS_SNO', 'L_DAILY_INSTRUCTION_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 12, '巨额赎回标志', 'N', 'LARGE_REDEEM_FLAG', 'C_EXCEED_FLAG', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 13, '保证金', 'N', 'MARGIN', 'EN_CBALANCE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 14, '成交金额', 'N', 'MATCH_AMT', 'EN_BALANCE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 15, '价格', 'N', 'MATCH_PRICE', 'EN_PRICE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 16, '成交数量', 'N', 'MATCH_QTY', 'EN_AMOUNT', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 17, '交易市场', 'N', 'MKT_CODE', 'C_MARKET_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 18, '产品编号', 'N', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 19, '转入方组合', 'N', 'RIVAL_COMB', 'L_IN_COMBI_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 20, '交易对手', 'N', 'RIVAL_ID', 'L_RIVAL_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 21, '转入方证券代码', 'N', 'RIVAL_SCR_CODE', 'VC_IN_REPORT_CODE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 22, '证券代码', 'N', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-outconfirm', 23, '股东代码', 'N', 'SECUID', 'VC_STOCKHOLDER_ID', NULL, NULL, NULL);
