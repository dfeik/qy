-- ============================================================
-- MySQL 版本（由 Oracle 版本自动转换）
-- 原文件: cmp_1_compare_scene_config_A8-O32-instruction.sql
-- 转换内容:
--   1. TO_CLOB(q'[...]') -> MySQL 字符串 / CONCAT()
--   2. 元数据表(ICC_COMPARE_*)添加前缀: 
--   3. A8业务表(OMS_/OMC_开头)添加前缀: 
--   4. O32业务表保持不变（Oracle库执行）
-- 编码: UTF-8
-- ============================================================

-- ICC 数据迁移核对工具：O32/A8 场景配置脚本
-- 说明：本脚本初始化 指令查询 场景配置。

DELETE FROM ICC_COMPARE_SCENE_CONFIG WHERE SCENE_CODE IN ('A8-O32-instruction');
INSERT INTO icc_compare_scene_config
(SCENE_CODE, SCENE_NAME, SOURCE_SYSTEM, SOURCE_TYPE, SOURCE_DATASOURCE, SOURCE_RESULT_SOURCE, SOURCE_INPUT_PARAM_PROCESSOR, SOURCE_OUTPUT_RESULT_PROCESSOR, TARGET_SYSTEM, TARGET_TYPE, TARGET_DATASOURCE, TARGET_RESULT_SOURCE, TARGET_INPUT_PARAM_PROCESSOR, TARGET_OUTPUT_RESULT_PROCESSOR, ENABLED_FLAG)
VALUES('A8-O32-instruction', '指令查询', 'A8', 'DB', 'A8', 'select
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
			SELECT
				BUSIDATE,
				INS_SNO,
				INS_MOD_SNO,
				INS_TYPE,
				INS_TARGET_TYPE,
				PRODUCT_ID,
				PRODUCT_NAME,
				PROJECT_ID,
				PROJECT_NAME,
				COMB_ID,
				COMB_NAME,
				SCR_ID,
				SCR_TYPE,
				SCR_CODE,
				SCR_NAME,
				SECUID,
				CTDN_SEAT_NO,
				TRD_POSITION_DIRECT,
				TRD_POSITION_TYPE,
				BSFLAG,
				SPECIAL_BUSI_FLAG,
				PRICE_LIMIT_TYPE,
				LOCK_STATUS,
				INS_BATCH_NO,
				INS_PRICE,
				INS_QTY,
				INS_AMT,
				INS_TARGET_VALUE,
				INS_VALID_BEGINDATE,
				INS_VALID_ENDDATE,
				INS_VALID_BEGIN_TIME,
				INS_VALID_END_TIME,
				INS_OPER,
				INS_DIRECT_OPER_NAME,
				INS_DATE,
				INS_TIME,
				FLOW_APPROVE_STATUS,
				DISPATCH_STATUS,
				INS_STATUS,
				PAUSE_STATUS,
				INS_SCR_CTRL_TYPE,
				INS_SCR_SNO,
				SCHEME_ID,
				MKT_CODE,
				QTY_RATIO,
				TD_ORD_QTY,
				TD_ORD_AMT,
				TD_MATCH_QTY,
				TD_MATCH_AMT,
				TOTAL_MATCH_QTY,
				TOTAL_MATCH_AMT,
				TOTAL_ORD_QTY,
				TOTAL_ORD_AMT,
				ALGORD_UNORD_PART,
				FNC_TOOL_CLASS,
				ORD_FINISH_STATUS,
				MATCH_FINISH_STATUS,
				CLEAR_SPD,
				RIVAL_NAME,
				RIVAL_ID,
				BB_DAYS,
				FST_DELIV_MTD,
				DUE_DELIV_MTD,
				FST_DELIV_DATE,
				DUE_DELIV_DATE,
				WEIGHT_TYPE,
				BLOCK_RIVAL_SEAT,
				BLOCK_TRD_AGR_NO,
				INS_SRC,
				ALGOR_MODEL_ID,
				ALGOR_ORD_STATUS,
				IB_TRD_MTD,
				REG_ORG,
				REMARK,
				RIVAL_SECUID,
				ORI_BSFLAG,
				RIVAL_SCR_CODE,
				RIVAL_MKT_CODE,
				LARGE_REDEEM_FLAG,
				DEAL_FINISH_DATE,
				MARGIN,
				APP_PRICE1,
				APP_QTY1,
				APP_PRICE2,
				APP_QTY2,
				APP_PRICE3,
				APP_QTY3,
				EXE_OPER,
				EXE_OPER_NAME,
				DISPATCH_OPER_ID,
				DISPATCH_OPER_NAME,
				DISPATCH_DATE,
				DISPATCH_TIME,
				DISPATCH_REFUSE_REASON,
				CONTRACT_CODE,
				RIVAL_PROJECT_ID,
				RIVAL_COMB_ID,
				DUE_CLEARAMT,
				PAY_DATE,
				EXE_DESC,
				QUOTE_TYPE,
				BUSI_CLASS_CODE,
				ALGOR_CHANNEL_ID,
				TRD_ALGOR_TYPE,
				OUT_INS_CALL_CODE,
				EX_SECUID,
				OFFERING_TYPE,
				OTHER_AMT,
				BASE_INTRRATE,
				INTR_DIFF_BPS,
				INSTR_SOURCE
			FROM
				(
				SELECT
					distinct max(a.BUSIDATE) as BUSIDATE,
					a.INS_SNO,
					a.INS_MOD_SNO,
					a.INS_TYPE,
					a.INS_TARGET_TYPE,
					b.PRODUCT_ID,
					max(b.PRODUCT_NAME) AS PRODUCT_NAME,
					b.PROJECT_ID,
					max(b.PROJECT_NAME) AS PROJECT_NAME,
					b.COMB_ID,
					max(b.COMB_NAME) AS COMB_NAME,
					CASE
						WHEN COUNT(*) > 1 THEN ''混合''
						ELSE MAX(b.SCR_ID)
					END AS SCR_ID,
					CASE
						WHEN COUNT(DISTINCT(b.SCR_ID)) > 1 THEN ''混合''
						ELSE MAX(b.SCR_CODE)
					END AS SCR_CODE,
					CASE
						WHEN COUNT(DISTINCT(b.SCR_ID)) > 1 THEN ''混合''
						ELSE MAX(b.SCR_NAME)
					END AS SCR_NAME,
					CASE
						WHEN COUNT(DISTINCT(b.SECUID)) > 1 THEN ''混合''
						ELSE MAX(b.SECUID)
					END AS SECUID,
					CASE
						WHEN COUNT(DISTINCT(b.CTDN_SEAT_NO)) > 1 THEN ''混合''
						ELSE MAX(b.CTDN_SEAT_NO)
					END AS CTDN_SEAT_NO,
					b.TRD_POSITION_DIRECT,
					MAX(b.TRD_POSITION_TYPE) AS TRD_POSITION_TYPE,
					CASE
						WHEN COUNT(*) > 1 THEN CASE
							WHEN COUNT(DISTINCT(b.BSFLAG)) = 1 THEN MAX(b.BSFLAG)
							ELSE ''混合''
						END
						ELSE MAX(b.BSFLAG)
					END AS BSFLAG,
					b.SPECIAL_BUSI_FLAG,
					CASE
						WHEN COUNT(DISTINCT(b.PRICE_LIMIT_TYPE)) > 1 THEN ''-''
						ELSE MAX(b.PRICE_LIMIT_TYPE)
					END AS PRICE_LIMIT_TYPE,
					a.LOCK_STATUS,
					a.INS_BATCH_NO,
					CASE
						WHEN COUNT(*) > 1 THEN -1
						ELSE MAX(b.INS_PRICE)
					END AS INS_PRICE,
					SUM(b.INS_QTY) AS INS_QTY,
					SUM(b.INS_AMT) AS INS_AMT,
					a.INS_TARGET_VALUE,
					a.INS_VALID_BEGINDATE,
					a.INS_VALID_ENDDATE,
					a.INS_VALID_BEGIN_TIME,
					a.INS_VALID_END_TIME,
					a.INS_OPER,
					a.INS_DIRECT_OPER_NAME,
					a.INS_DATE,
					a.INS_TIME,
					a.FLOW_APPROVE_STATUS,
					a.DISPATCH_STATUS,
					a.INS_STATUS,
					a.PAUSE_STATUS,
					b.INS_SCR_CTRL_TYPE,
					b.INS_SCR_SNO,
					c.SCHEME_ID,
					b.MKT_CODE,
					MAX(c.QTY_RATIO) AS QTY_RATIO,
					SUM(b.TD_ORD_QTY) AS TD_ORD_QTY,
					SUM(b.TD_ORD_AMT) AS TD_ORD_AMT,
					SUM(b.TD_MATCH_QTY) AS TD_MATCH_QTY,
					SUM(b.TD_MATCH_AMT) AS TD_MATCH_AMT,
					SUM(b.TOTAL_MATCH_QTY) AS TOTAL_MATCH_QTY,
					SUM(b.TOTAL_MATCH_AMT) AS TOTAL_MATCH_AMT,
					SUM(b.TOTAL_ORD_QTY) AS TOTAL_ORD_QTY,
					SUM(b.TOTAL_ORD_AMT) AS TOTAL_ORD_AMT,
					c.ALGORD_UNORD_PART,
					MAX(b.FNC_TOOL_CLASS) AS FNC_TOOL_CLASS,
					b.ORD_FINISH_STATUS,
					b.MATCH_FINISH_STATUS,
					b.CLEAR_SPD,
					b.RIVAL_NAME,
					b.RIVAL_ID,
					b.BB_DAYS,
					b.FST_DELIV_MTD,
					b.DUE_DELIV_MTD,
					b.FST_DELIV_DATE,
					b.DUE_DELIV_DATE,
					a.WEIGHT_TYPE,
					e.BLOCK_RIVAL_SEAT,
					e.BLOCK_TRD_AGR_NO,
					a.INS_SRC,
					a.ALGOR_MODEL_ID,
					a.ALGOR_ORD_STATUS,
					c.IB_TRD_MTD,
					b.REG_ORG,
					a.REMARK,
					e.RIVAL_SECUID,
					c.ORI_BSFLAG,
					b.RIVAL_SCR_CODE,
					b.RIVAL_MKT_CODE,
					MAX(CASE WHEN b.SPECIAL_BUSI_FLAG = ''20'' then ''20'' WHEN b.SPECIAL_BUSI_FLAG = ''21'' then ''21'' ELSE '''' END) AS LARGE_REDEEM_FLAG,
					c.DEAL_FINISH_DATE,
					MAX(b.MARGIN) AS MARGIN,
					MAX(c.APP_PRICE1) AS APP_PRICE1,
					MAX(c.APP_QTY1) AS APP_QTY1,
					MAX(c.APP_PRICE2) AS APP_PRICE2,
					MAX(c.APP_QTY2) AS APP_QTY2,
					MAX(c.APP_PRICE3) AS APP_PRICE3,
					MAX(c.APP_QTY3) AS APP_QTY3,
					b.EXE_OPER,
					b.EXE_OPER_NAME,
					b.DISPATCH_OPER_ID,
					b.DISPATCH_OPER_NAME,
					b.DISPATCH_DATE,
					b.DISPATCH_TIME,
					c.DISPATCH_REFUSE_REASON,
					MAX(b.CONTRACT_CODE) AS CONTRACT_CODE,
					b.RIVAL_PROJECT_ID,
					b.RIVAL_COMB_ID,
					MAX(b.DUE_CLEARAMT) AS DUE_CLEARAMT,
					MAX(b.PAY_DATE) AS PAY_DATE,
					a.EXE_DESC,
					a.QUOTE_TYPE,
					a.BUSI_CLASS_CODE,
					f.ALGOR_CHANNEL_ID,
					f.TRD_ALGOR_TYPE,
					a.OUT_INS_CALL_CODE,
					h.EX_SECUID,
					b.OFFERING_TYPE,
					b.SCR_TYPE,
					b.OTHER_AMT,
					CASE
						WHEN g.FIELD_NAME = ''baseIntrrate'' THEN MAX(g.FIELD_CODE)
						ELSE '' ''
					END AS BASE_INTRRATE,
					CASE
						WHEN g.FIELD_NAME = ''intrDiffBps'' THEN MAX(g.FIELD_CODE)
						ELSE '' ''
					END AS INTR_DIFF_BPS,
					CASE
						WHEN a.OUT_INS_CALL_CODE IS NULL
						OR a.OUT_INS_CALL_CODE = '' '' THEN ''0''
						ELSE ''1''
					END AS INSTR_SOURCE
				FROM
					A8HIS_QY.H_OMS_INSTRUCTION a
				LEFT JOIN A8HIS_QY.H_OMS_INSTRUCTSTOCK b ON
					a.INS_SNO = b.INS_SNO
					AND a.INS_MOD_SNO = b.INS_MOD_SNO
					AND a.INS_DATE = b.INS_DATE
					AND A.BUSIDATE = B.BUSIDATE
				LEFT JOIN A8HIS_QY.H_OMS_INSTRUCT_SPECIAL_DETAIL c ON
					a.INS_SNO = c.INS_SNO
					AND a.INS_MOD_SNO = c.INS_MOD_SNO
					AND a.INS_DATE = c.INS_DATE
					AND A.BUSIDATE = C.BUSIDATE
				LEFT JOIN A8HIS_QY.H_OMS_INSTRUCTION_RIVAL e ON
					a.INS_SNO = e.INS_SNO
					AND a.INS_MOD_SNO = e.INS_MOD_SNO
					AND a.INS_DATE = e.INS_DATE
					AND A.BUSIDATE = E.BUSIDATE
				LEFT JOIN A8HIS_QY.H_OMS_INSTRALGORPARAMS f ON
					a.INS_SNO = f.INS_SNO
					AND a.INS_MOD_SNO = f.INS_MOD_SNO
					AND a.INS_DATE = f.INS_DATE
					AND A.BUSIDATE = f.BUSIDATE
				LEFT JOIN A8HIS_QY.H_OMS_INS_BUSI_EXT_FIELD g ON
					a.INS_SNO = g.INS_SNO
					AND a.INS_MOD_SNO = g.INS_MOD_SNO
					AND a.INS_DATE = g.INS_DATE
					AND A.BUSIDATE = g.BUSIDATE
				LEFT JOIN OMC_SECUID h ON
					b.MKT_CODE = h.MKT_CODE
					and b.SECUID = h.SECUID
				WHERE
					A.BUSIDATE >= (select trd_enddate from omc_sysconfig)
					and A.BUSIDATE <= (select trd_enddate from omc_sysconfig)
				GROUP BY
					a.INS_SNO,
					a.INS_MOD_SNO,
					a.INS_TYPE,
					a.INS_TARGET_TYPE,
					b.PRODUCT_ID,
					b.PROJECT_ID,
					b.COMB_ID,
					b.TRD_POSITION_DIRECT,
					b.SPECIAL_BUSI_FLAG,
					a.LOCK_STATUS,
					a.INS_BATCH_NO,
					a.INS_TARGET_VALUE,
					a.INS_VALID_BEGINDATE,
					a.INS_VALID_ENDDATE,
					a.INS_VALID_BEGIN_TIME,
					a.INS_VALID_END_TIME,
					a.INS_OPER,
					a.INS_DIRECT_OPER_NAME,
					a.INS_DATE,
					a.INS_TIME,
					a.FLOW_APPROVE_STATUS,
					a.DISPATCH_STATUS,
					a.INS_STATUS,
					a.PAUSE_STATUS,
					b.INS_SCR_CTRL_TYPE,
					b.INS_SCR_SNO,
					c.SCHEME_ID,
					b.MKT_CODE,
					c.ALGORD_UNORD_PART,
					b.ORD_FINISH_STATUS,
					b.MATCH_FINISH_STATUS,
					b.CLEAR_SPD,
					b.RIVAL_NAME,
					b.RIVAL_ID,
					b.BB_DAYS,
					b.FST_DELIV_MTD,
					b.DUE_DELIV_MTD,
					b.FST_DELIV_DATE,
					b.DUE_DELIV_DATE,
					a.WEIGHT_TYPE,
					e.BLOCK_RIVAL_SEAT,
					e.BLOCK_TRD_AGR_NO,
					a.INS_SRC,
					a.ALGOR_MODEL_ID,
					a.ALGOR_ORD_STATUS,
					c.IB_TRD_MTD,
					b.REG_ORG,
					a.REMARK,
					e.RIVAL_SECUID,
					c.ORI_BSFLAG,
					b.RIVAL_SCR_CODE,
					b.RIVAL_MKT_CODE,
					c.DEAL_FINISH_DATE,
					b.EXE_OPER,
					b.EXE_OPER_NAME,
					b.DISPATCH_OPER_ID,
					b.DISPATCH_OPER_NAME,
					b.DISPATCH_DATE,
					b.DISPATCH_TIME,
					c.DISPATCH_REFUSE_REASON,
					b.RIVAL_PROJECT_ID,
					b.RIVAL_COMB_ID,
					a.EXE_DESC,
					a.QUOTE_TYPE,
					a.BUSI_CLASS_CODE,
					f.ALGOR_CHANNEL_ID,
					f.TRD_ALGOR_TYPE,
					a.OUT_INS_CALL_CODE,
					h.EX_SECUID,
					b.OFFERING_TYPE,
					b.SCR_TYPE,
					b.OTHER_AMT,
					g.FIELD_NAME ) t
			WHERE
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
							and oobr.product_id = t.product_id
							and oobr.project_id = t.project_id
							and oobr.comb_id = t.comb_id ))
				and 77 = 77
				and ((''8888'' = ''8888''
					or 9 != 9 )
				or (INS_OPER is not null
					and INS_OPER = ''8888''))
				and 4 = 4 /* 指令来源，0-本方指令，1-三方指令 */
				) srcTempTable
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
	order by
		INS_DATE DESC,
		INS_SNO,
		INS_MOD_SNO) temp
where
	937 = 937', 'DefaultInputProcessor', 'DefaultOutputProcessor', 'O32', 'DB', 'O32', 'SELECT
	tempa.l_instruction_no,
	-1 balanceDivFund ,
	-1 DealDivFund,
	tempa.vc_minor_bank,
	tempa.l_date * 1000000 + 100000 + tempa.l_daily_instruction_no l_daily_instruction_no,
	tempa.vc_ip_address,
	tempa.vc_mac,
	tempa.c_exchange_type_bd,
	tempa.c_option_type,
	tempa.VC_VOLSERIAL_NO,
	tempa.vc_channel_name,
	tempa.VC_RIVALTRADER_ID,
	tempa.VC_RIVALTRADER_NAME,
	tempa.c_fastredemption_flag,
	tempa.vc_saleorg_code,
	tempa.en_pricebp ,
	tempa.C_AUTODROP_FLAG ,
	tempa.l_busin_begin_date ,
	tempa.c_bulkunderweight_flag ,
	tempa.c_Multi_Ins_Relate_Flag ,
	tempa.l_busin_end_date,
	tempa.vc_ErrorMsg,
	tempa.c_report_status,
	tempa.l_batch_serial_no,
	tempa.l_stock_serial_no,
	tempa.c_source,
	tempa.c_quote_side,
	tempa.vc_source_no,
	tempa.c_papery_approve,
	tempa.l_group_id,
	tempa.l_CurrencyCount,
	tempa.c_cancel_dispense_status,
	tempa.l_fund_id,
	tempa.vc_execute_explain,
	tempa.basecombi_id,
	tempa.l_stockcombi_id,
	tempa.l_settle_lock_operator,
	tempa.l_limit_operator,
	tempa.c_group_type,
	tempa.vc_report_code,
	tempa.vc_stock_name,
	tempa.vc_inter_code,
	tempa.vc_entrustdir_name,
	tempa.c_price_type,
	tempa.en_price1,
	tempa.l_amount,
	tempa.l_calrate_amount,
	tempa.VC_FUND_NAME,
	tempa.VC_FUND_CODE,
	tempa.L_BASECOMBI_ID,
	tempa.c_entrust_execute_status,
	tempa.c_deal_execute_status,
	tempa.c_owner_bailtype,
	tempa.c_rival_bailtype,
	tempa.vc_tel_no,
	tempa.vc_ric_code,
	tempa.vc_bloomberg_code,
	tempa.vc_cusip_code,
	tempa.vc_sedol_code,
	tempa.vc_international_code,
	tempa.l_today_entrust_amount,
	tempa.l_today_deal_amount,
	tempa.l_total_entrust_amount,
	tempa.l_total_deal_amount,
	tempa.en_avg_price,
	tempa.en_today_avg_price,
	tempa.en_balance1,
	tempa.en_prepay_balance,
	tempa.undoentrustamount,
	tempa.undodealamount,
	tempa.en_profit_ratio,
	tempa.vc_trade_rival_name,
	tempa.l_trade_rival_no,
	tempa.l_settle_speed,
	tempa.l_hg_days,
	CASE
		WHEN tempa.c_first_settle_type IS NULL
		OR tempa.c_first_settle_type = ''!'' THEN ''''
		ELSE tempa.c_first_settle_type
	END c_first_settle_type,
	CASE
		WHEN tempa.c_second_settle_type IS NULL
		OR tempa.c_second_settle_type = ''!'' THEN ''''
		ELSE tempa.c_second_settle_type
	END c_second_settle_type,
	tempa.en_today_deal_balance,
	tempa.en_today_entrust_balance,
	tempa.l_first_settle_date,
	tempa.l_second_settle_date,
	tempa.c_require_origin,
	tempa.c_purpose_type,
	tempa.c_invest_type,
	CASE
		tempa.c_position_flag 
		WHEN ''g'' THEN ''0''
		WHEN ''h'' THEN ''1''
		WHEN ''b'' THEN ''2''
		WHEN ''1'' THEN ''B''
		WHEN ''2'' THEN ''S''
		WHEN ''e'' THEN ''J''
		WHEN ''5'' THEN ''M''
		WHEN ''6'' THEN ''S''
		WHEN ''7'' THEN ''M''
		ELSE ''B''
	END C_POSITION_FLAG,
	CASE
		tempa.c_invest_type WHEN ''b'' THEN ''1''
		WHEN ''c'' THEN ''2''
		ELSE ''0''
	END TRD_POSITION_TYPE,
	tempa.c_target_type,
	tempa.en_target_value,
	tempa.c_trade_reason,
	tempa.l_entrust_undeal_amount,
	tempa.l_direct_date,
	tempa.l_direct_time,
	tempa.c_busin_class,
	tempa.l_direct_operator,
	tempa.l_direct_instead_operator,
	tempa.l_begin_date,
	tempa.l_end_date,
	tempa.l_begin_time,
	tempa.l_end_time,
	tempa.c_paystock_mode,
	tempa.l_index_daily_modify-1 l_index_daily_modify,
	tempa.c_instruction_status,
	tempa.l_date,
	tempa.l_index_modify_instruction,
	tempa.c_instruction_type,
	tempa.C_STATUS,
	tempa.vc_assess_result,
	tempa.vc_summary,
	tempa.vc_summary2,
	tempa.l_operator_no,
	tempa.c_approve_status,
	tempa.c_dispense_status,
	tempa.C_CANCEL_APPROVE_STATUS,
	tempa.C_CANCEL_APPROVE_STATUS C_CANCEL_APPROVE_STATUS1,
	tempa.C_DIRECT_APPROVE_STATUS,
	tempa.L_INVEST_ADVISER,
	tempa.l_approve_time,
	tempa.l_approve_operator,
	tempa.l_dispense_time,
	tempa.l_dispense_operator,
	tempa.vc_approve_refuse_reason,
	tempa.vc_dispense_refuse_reason,
	tempa.l_modify_date,
	tempa.l_modify_time,
	tempa.l_modify_operator,
	tempa.l_cancel_date,
	tempa.l_cancel_time,
	tempa.l_cancel_operator,
	tempa.vc_modify_reason,
	tempa.vc_cancel_reason,
	tempa.c_stock_target_type,
	tempa.c_instruction_level,
	tempa.vc_currency_no,
	tempa.en_balance,
	tempa.c_lock_flag,
	tempa.en_fullprice,
	tempa.en_fullbalance,
	tempa.en_todayentrust_balance,
	tempa.en_totalentrust_balance,
	tempa.en_totaldeal_balance,
	tempa.en_todaydeal_balance,
	tempa.market_avg_price,
	tempa.en_valid_deal_price,
	tempa.en_valid_deal_balance,
	tempa.l_valid_deal_amount,
	tempa.en_valid_deal_percent,
	tempa.en_market_deal_percent,
	tempa.vc_other_inter_code,
	tempa.vc_other_inter_name,
	tempa.l_other_fund_id,
	tempa.l_other_combi_id,
	tempa.c_other_invest_type,
	tempa.vc_other_market,
	tempa.c_exceed_flag,
	tempa.en_fee,
	tempa.c_price_control_type,
	tempa.l_contract_no,
	tempa.vc_local_currency_no,
	tempa.l_limit_time,
	tempa.l_notify_days,
	tempa.c_deposit_type,
	tempa.c_interest_pay_type,
	tempa.L_PAY_INTEVAL,
	tempa.C_PAY_INTEVAL_UNIT,
	tempa.VC_INTER_NO,
	tempa.VC_CONTRACT_NO,
	tempa.c_need_repo,
	tempa.l_draw_date,
	tempa.asset_id,
	tempa.l_asset_id,
	tempa.en_estimatecash,
	tempa.en_etf_instead_balance,
	tempa.en_rate,
	tempa.c_limit_unit,
	tempa.vc_schema_no,
	tempa.c_etf_auto,
	tempa.vc_broker_no,
	tempa.vc_external_no,
	tempa.c_fund_bonus_type,
	tempa.c_max_market_no,
	(CASE
		WHEN tempa.C_MARKET_NO = ''1'' THEN ''001''
		WHEN tempa.C_MARKET_NO = ''2'' THEN ''002''
		WHEN tempa.C_MARKET_NO = ''3'' THEN ''011''
		WHEN tempa.C_MARKET_NO = ''4'' THEN ''009''
		WHEN tempa.C_MARKET_NO = ''5'' THEN ''003''
		WHEN tempa.C_MARKET_NO = ''6'' THEN ''004''
		WHEN tempa.C_MARKET_NO = ''7'' THEN ''007''
		WHEN tempa.C_MARKET_NO = ''9'' THEN ''010''
		WHEN tempa.C_MARKET_NO = ''j'' THEN ''006''
		WHEN tempa.C_MARKET_NO = ''k'' THEN ''012''
		WHEN tempa.C_MARKET_NO = ''n'' THEN ''015''
		WHEN tempa.C_MARKET_NO = ''o'' THEN ''016''
		WHEN tempa.C_MARKET_NO = ''r'' THEN ''018''
		ELSE ''001''
	END) C_MARKET_NO,
	tempa.vc_issuer_name,
	tempa.C_BONDACCOUNT_TYPE,
	tempa.en_fullbalance_sum,
	tempa.en_todayentrust_balance_sum,
	tempa.en_totalentrust_balance_sum,
	tempa.en_totaldeal_balance_sum,
	tempa.en_todaydeal_balance_RMB,
	tempa.en_todaydeal_balance_sum,
	tempa.en_undeal_balance_RMB,
	tempa.en_undeal_balance_RMB_sum,
	tempa.en_balance1_sum,
	tempa.en_balance_sum,
	tempa.en_balance_RMB,
	tempa.c_operator_assess,
	tempa.C_BRANCH_DEAL_STATUS,
	tempa.C_BRANCH_STATUS,
	tempa.VC_BRANCH_FAIL_REASON,
	tempa.C_CANCEL_BRANCH_STATUS,
	tempa.C_CANCEL_BRANCH_DEAL_STATUS,
	tempa.c_yield_ratio_type,
	tempa.vc_engaged_no,
	tempa.VC_RIVAL_SEAT,
	tempa.vc_rival_holder,
	tempa.EN_EARNEST_BALANCE,
	tempa.c_trade_type,
	CASE
		WHEN tempa.vc_entrustdir_name IN (''47'', ''49'') THEN           
         decode(nvl(tempa.c_deal_execute_status, ''1''), ''1'', 0, 100)
		WHEN tempa.vc_entrustdir_name IN (''*'', ''+'', ''2a'', ''2b'', ''2e'', ''2f'') THEN   
         decode(tempa.l_calrate_amount,                                       
                       0,                                                            
                       0,                                                            
                       trunc(tempa.L_TOTAL_DEAL_AMOUNT / tempa.l_calrate_amount * 100, 2))
		ELSE                                                             
         decode(tempa.C_STOCK_TARGET_TYPE,                               
                ''1'',                                                   
                decode(tempa.EN_BALANCE,                                 
                       0,                                                
                       0,                                                
                       trunc(tempa.EN_TOTALDEAL_BALANCE / tempa.EN_BALANCE * 100, 2)),         
                decode(tempa.l_calrate_amount,                                       
                       0,                                                            
                       0,                                                            
                       trunc(tempa.L_TOTAL_DEAL_AMOUNT / tempa.l_calrate_amount * 100, 2)))
	END EN_TOTALDEAL_RATIO,
	CASE
		WHEN tempa.vc_entrustdir_name IN (''47'', ''49'') THEN                       
         decode(nvl(tempa.c_entrust_execute_status, ''1''), ''1'', 0, 100)
		WHEN tempa.vc_entrustdir_name IN (''*'', ''+'', ''2a'', ''2b'', ''2e'', ''2f'') THEN           
         decode(tempa.l_calrate_amount,                                       
                       0,                                                            
                       0,                                                            
                       trunc(tempa.L_TOTAL_ENTRUST_AMOUNT / tempa.l_calrate_amount * 100, 2))
		ELSE                                                                         
         decode(tempa.C_STOCK_TARGET_TYPE,                                           
                ''1'',                                                               
                decode(tempa.EN_BALANCE,                                             
                       0,                                                            
                       0,                                                            
                       trunc(tempa.EN_TOTALENTRUST_BALANCE / tempa.EN_BALANCE * 100, 2)),      
                decode(tempa.l_calrate_amount,                                       
                       0,                                                            
                       0,                                                            
                       trunc(tempa.L_TOTAL_ENTRUST_AMOUNT / tempa.l_calrate_amount * 100, 2)))
	END EN_TOTALENTRUST_RATIO,
	tempa.sNowCurrencyNo ,
	tempa.DQQSBALANCE,
	tempa.changeratio,
	tempa.SSTYPE ,
	tempa.c_covered ,
	tempa.l_approve_busin_date ,
	tempa.c_clear_type ,
	tempa.vc_adviser_station,
	tempa.vc_origin_contract_no,
	tempa.vc_compact_id,
	tempa.c_oper_flag,
	tempa.c_clear_mode,
	tempa.en_net_price,
	tempa.c_institution_type,
	tempa.EN_FUTURE_BALANCE,
	tempa.L_ADVISE_ID,
	tempa.VC_TRADE_FEEDBACK,
	tempa.L_FEEDBACK_DATE,
	tempa.L_FEEDBACK_TIME,
	tempa.D_DATETIME,
	tempa.D_DEAL_COMPLETE_DATE,
	tempa.c_stock_type,
	tempa.vc_mixed_type,
	tempa.l_crmw_batch_serial_no,
	tempa.L_FEEDBACK_STATUS,
	tempa.c_trustee,
	tempa.c_asset_class,
	tempa.C_PASS_SPPI_TEST,
	tempa.vc_custom_class,
	tempa.C_QUOTE_TYPE,
	tempa.vc_tradePurpose,
	tempa.l_inquire_id,
	tempa.c_cash_status,
	tempa.vc_otherTradePurpose,
	sf_get_ifrs_invest(tempa.l_fund_id, tempa.c_market_no, tempa.c_stock_type, tempa.vc_mixed_type, tempa.vc_inter_code, tempa.c_invest_type, tempa.l_asset_id, tempa.L_BASECOMBI_ID, tempa.c_asset_class, tempa.C_PASS_SPPI_TEST, tempa.vc_custom_class, ''0'') C_INVEST_TYPE_NEW 
,
	tempa.VC_RIVALMEMBER_ID,
	tempa.VC_RIVALINVESTOR_ID,
	tempa.VC_RIVALINVESTOR_NAME,
	tempa.VC_RIVALINVESTOR_TYPE,
	tempa.en_target_value en_position_ratio,
	tempa.c_allredm_flag,
	tempa.vc_busin_flag_no,
	tempa.C_SELF_MARKET,
	tempa.C_RIVAL_MARKET,
	tempa.C_IS_INTERCONNECTION,
	tempa.c_business_finish_flag,
	tempa.c_dispute_resolutio,
	tempa.c_pledged_replace_type,
	tempa.l_grace_period,
	tempa.c_disposal_flag,
	tempa.vc_basket_no,
	tempa.c_buyout_bonds_flag,
	tempa.c_cash_settle_type,
	tempa.vc_report_seat,
	tempa.vc_stockholder_id,
	CASE
		WHEN tempa.c_entrust_direction = ''O''
		OR tempa.c_entrust_direction IN (''11'', ''12'', ''13'') THEN ''00''
		WHEN tempa.c_entrust_direction IN (''P'', ''p'')
		OR (tempa.c_entrust_direction = ''C''
		AND tempa.c_market_no = ''6'') THEN ''03''
		WHEN tempa.c_entrust_direction IN (''Q'', ''q'') THEN ''04''
		WHEN tempa.c_entrust_direction = ''D''
		OR (tempa.c_entrust_direction = ''r''
		AND tempa.c_market_no IN (''1'', ''2'')) THEN ''05''
		WHEN tempa.c_entrust_direction = ''z'' THEN ''06''
		WHEN tempa.c_entrust_direction = ''33'' THEN ''07''
		WHEN tempa.c_entrust_direction = ''34'' THEN ''08''
		WHEN tempa.c_entrust_direction = ''1'' THEN ''0B''
		WHEN tempa.c_entrust_direction = ''2'' THEN ''0S''
		WHEN tempa.c_entrust_direction = ''C''
		AND tempa.c_market_no = ''5'' THEN ''2B''
		WHEN tempa.c_entrust_direction = ''C'' THEN ''0D''
		WHEN tempa.c_entrust_direction = ''b'' THEN ''0E''
		WHEN tempa.c_entrust_direction = ''A'' THEN ''0G''
		WHEN tempa.c_entrust_direction = ''B'' THEN ''0H''
		WHEN tempa.c_entrust_direction = ''9'' THEN ''0J''
		WHEN tempa.c_entrust_direction = ''E'' THEN ''0k''
		WHEN tempa.c_entrust_direction IN (''T'') THEN ''0n''
		WHEN tempa.c_entrust_direction IN (''U'') THEN ''0p''
		WHEN tempa.c_entrust_direction = ''5'' THEN ''0R''
		WHEN tempa.c_entrust_direction = ''6'' THEN ''0Q''
		WHEN tempa.c_entrust_direction = ''e'' THEN ''0u''
		WHEN tempa.c_entrust_direction = ''f'' THEN ''0v''
		WHEN tempa.c_entrust_direction = ''0'' THEN ''0Y''
		WHEN tempa.c_entrust_direction = ''G'' THEN ''0Z''
		WHEN tempa.c_entrust_direction = ''g'' THEN ''0z''
		WHEN tempa.c_entrust_direction = ''15'' THEN ''0b''
		WHEN tempa.c_entrust_direction = ''16'' THEN ''0c''
		WHEN tempa.c_entrust_direction = ''V''
		AND tempa.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1U''
		WHEN tempa.c_entrust_direction = ''Y''
		AND tempa.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1V''
		WHEN tempa.c_entrust_direction = ''X''
		AND tempa.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1W''
		WHEN tempa.c_entrust_direction = ''W''
		AND tempa.c_market_no IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN ''1X''
		WHEN tempa.c_entrust_direction = ''1k'' THEN ''1a''
		WHEN tempa.c_entrust_direction = ''K'' THEN ''2C''
		WHEN tempa.c_entrust_direction = ''F'' THEN ''2D''
		WHEN tempa.c_entrust_direction = ''i'' THEN ''2G''
		WHEN tempa.c_entrust_direction = ''1e'' THEN ''2Y''
		WHEN tempa.c_entrust_direction = ''20'' THEN ''2y''
		WHEN tempa.c_entrust_direction = ''3'' THEN ''3B''
		WHEN tempa.c_entrust_direction IN (''18'', ''8'', ''38'', ''40'', ''43'') THEN ''3Q''
		WHEN tempa.c_entrust_direction IN (''17'', ''7'', ''37'', ''39'', ''42'') THEN ''3R''
		WHEN tempa.c_entrust_direction = ''4'' THEN ''3S''
		WHEN tempa.c_entrust_direction = ''26'' THEN ''3d''
		WHEN tempa.c_entrust_direction = ''27'' THEN ''3e''
		WHEN tempa.c_entrust_direction = ''{'' THEN ''4B''
		WHEN tempa.c_entrust_direction = ''*'' THEN ''4M''
		WHEN tempa.c_entrust_direction = ''+'' THEN ''4N''
		WHEN tempa.c_entrust_direction = ''['' THEN ''4S''
		WHEN tempa.c_entrust_direction = '']'' THEN ''5B''
		WHEN tempa.c_entrust_direction = ''}'' THEN ''5S''
		WHEN tempa.c_entrust_direction = ''`'' THEN ''6B''
		WHEN tempa.c_entrust_direction = ''V''
		AND tempa.c_market_no IN (''1'', ''2'') THEN ''7A''
		WHEN tempa.c_entrust_direction = ''Y''
		AND tempa.c_market_no IN (''1'', ''2'') THEN ''7B''
		WHEN tempa.c_entrust_direction = ''X''
		AND tempa.c_market_no IN (''1'', ''2'') THEN ''7C''
		WHEN tempa.c_entrust_direction = ''W''
		AND tempa.c_market_no IN (''1'', ''2'') THEN ''7D''
		WHEN tempa.c_entrust_direction = ''R'' THEN ''7G''
		WHEN tempa.c_entrust_direction = ''67'' THEN ''7H''
		WHEN tempa.c_entrust_direction = ''68'' THEN ''7I''
		WHEN tempa.c_entrust_direction = ''S'' THEN ''7J''
		WHEN tempa.c_entrust_direction = ''71'' THEN ''7K''
		WHEN tempa.c_entrust_direction = ''23'' THEN ''7S''
		WHEN tempa.c_entrust_direction = ''N'' THEN ''7e''
		WHEN tempa.c_entrust_direction = ''m'' THEN ''85''
		WHEN tempa.c_entrust_direction = ''n'' THEN ''86''
		WHEN tempa.c_entrust_direction = ''2t'' THEN ''FU''
		WHEN tempa.c_entrust_direction = ''2s'' THEN ''FV''
		WHEN tempa.c_entrust_direction = ''?'' THEN ''QM''
		WHEN tempa.c_entrust_direction = ''-'' THEN ''QN''
		ELSE ''-''
	END c_entrust_direction,
	tempa.en_last_price,
	tempa.vc_draft_enable,
	tempa.vc_rate_type,
	tempa.vc_rate_code,
	tempa.c_assistant_approve_status,
	tempa.vc_assistant_approve_reason,
	tempa.l_assistant_approve_operator,
	tempa.vc_combistrategy_code,
	tempa.vc_combistrategy_name,
	tempa.c_entrust_cancel_status,
	tempa.c_deal_cancel_concurrent,
	tempa.l_busin_direct_date,
	tempa.en_expire_balance,
	tempa.l_redeem_liquidate,
	tempa.en_risk_ggt_sum,
	tempa.en_risk_ggt,
	tempa.vc_institution_name,
	tempa.vc_fund_managers,
	tempa.vc_invest_advise_no,
	tempa.vc_invest_advise_org,
	tempa.vc_layering,
	tempa.vc_third_flow_id,
	tempa.c_third_flow_approve_status,
	tempa.en_replace_balance
FROM
	(
	SELECT
		min(a.l_instruction_no) l_instruction_no,
		min(a.l_busin_begin_date) l_busin_begin_date,
		min(a.l_busin_end_date) l_busin_end_date,
		min(a.l_daily_instruction_no) l_daily_instruction_no,
		min(a.l_batch_serial_no) l_batch_serial_no,
		-1 EN_FUND_ASSET ,
		min(i.vc_minor_bank) vc_minor_bank,
		min(nvl(b.l_inquire_id, 0)) l_inquire_id,
		min(nvl(b.c_cash_status, ''0'')) c_cash_status,
		min(decode(ascii(b.vc_channel_name), 0, nvl(toc.vc_channel_name, decode(b.vc_saleorg_code, ''1'', ''直销'', '''')), nvl(b.vc_channel_name, nvl(toc.vc_channel_name, decode(b.vc_saleorg_code, ''1'', ''直销'', ''''))))) vc_channel_name,
		min(tswap.c_exchange_type) c_exchange_type_bd,
		min(b.c_fastredemption_flag) c_fastredemption_flag,
		min(b.vc_saleorg_code) vc_saleorg_code,
		min(a.vc_ip_address) vc_ip_address,
		min(b.VC_RIVALTRADER_ID) VC_RIVALTRADER_ID,
		min(b.VC_RIVALTRADER_NAME) VC_RIVALTRADER_NAME,
		min(a.vc_mac) vc_mac,
		min(a.VC_VOLSERIAL_NO) VC_VOLSERIAL_NO,
		min(b.l_stock_serial_no) l_stock_serial_no,
		min(b.en_prepay_balance) en_prepay_balance,
		min(b.c_bulkunderweight_flag) c_bulkunderweight_flag,
		min(b.c_Multi_Ins_Relate_Flag) c_Multi_Ins_Relate_Flag,
		min(a.c_source) c_source,
		min(nvl(b.en_pricebp, 0)) en_pricebp,
		min(nvl(b.C_AUTODROP_FLAG, 0)) C_AUTODROP_FLAG,
		min(a.vc_source_no) vc_source_no,
		min(a.c_quote_side) c_quote_side,
		'''' c_report_status,
		'''' vc_ErrorMsg,
		min(a.c_papery_approve) c_papery_approve,
		min(a.l_group_id) l_group_id ,
		min(a.c_cancel_dispense_status) c_cancel_dispense_status,
		min(a.l_fund_id) l_fund_id,
		CASE
			WHEN (count(DISTINCT f.l_fund_id) <= 1) THEN min(f.VC_FUND_NAME)
			ELSE ''混合''
		END VC_FUND_NAME,
		CASE
			WHEN (count(DISTINCT f.l_fund_id) <= 1) THEN min(f.vc_fund_code)
			ELSE ''混合''
		END vc_fund_code,
		min(a.vc_execute_explain) vc_execute_explain,
		min(a.l_basecombi_id) basecombi_id,
		min(b.l_basecombi_id) l_stockcombi_id,
		min(a.l_settle_lock_operator) l_settle_lock_operator ,
		min(a.l_limit_operator) l_limit_operator,
		min(a.c_price_control_type) c_price_control_type,
		(CASE
			WHEN (count (DISTINCT c.c_asset_class)= 1)
			AND
        (count(DISTINCT b.en_price1) = 1)
			AND
        (count(DISTINCT nvl(b.en_interest, 0)) = 1)
			AND
        (count(DISTINCT b.c_entrust_direction) = 1)
			AND    
        (instr(''T,U,A,B,N,1k,0'', min(b.c_entrust_direction))= 0)
			AND (min(c.c_asset_class)= ''3'')
			AND
        (count(DISTINCT nvl(p.c_net_price, ''0''))= 1) THEN
        CASE
				WHEN min(c.c_stock_property)= ''1''
				AND min(b.en_fact_price)= 0
				AND instr(''1,3'', min(b.c_entrust_direction)) <> 0 THEN
               min(decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price))
				WHEN min(c.c_stock_property)= ''1''
				AND min(b.en_fact_price)= 0
				AND instr(''2,4'', min(b.c_entrust_direction)) <> 0 THEN
               min(decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price))
				ELSE decode(min( nvl(p.c_net_price, ''0'')), ''0'', min(b.en_price1)-min(b.en_interest), min(decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price)))
			END
			ELSE -2
		END)
 en_net_price,
		CASE
			WHEN (count(DISTINCT t.c_group_type) <= 1) THEN min(t.c_group_type)
			ELSE ''混合''
		END c_group_type,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) <= 1) THEN min(c.vc_report_code)
			ELSE ''混合''
		END vc_report_code,
		CASE
			WHEN (count(DISTINCT nvl(c.vc_layering, ''-1'')) <= 1) THEN min(c.vc_layering)
			ELSE ''混合''
		END vc_layering,
		min(a.VC_THIRD_FLOW_ID) VC_THIRD_FLOW_ID,
		min(a.C_THIRD_FLOW_APPROVE_STATUS) C_THIRD_FLOW_APPROVE_STATUS,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) <= 1) THEN min(c.vc_stock_name)
			ELSE ''混合''
		END vc_stock_name,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) <= 1) THEN min(b.vc_inter_code)
			ELSE ''-1''
		END vc_inter_code,
		CASE
			WHEN (min(a.c_busin_class) = ''f'')
			AND (count(DISTINCT b.c_entrust_direction)= 2) THEN min(tr.c_entrust_direction)
			ELSE CASE
				WHEN (count(DISTINCT b.c_entrust_direction) = 1) THEN min(b.c_entrust_direction)
				ELSE '' ''
			END
		END vc_entrustdir_name,
		CASE
			WHEN (count(DISTINCT b.c_price_type) = 1) THEN min(b.c_price_type)
			ELSE '' ''
		END c_price_type,
		CASE
			WHEN (min(a.c_busin_class) = ''f'')
			AND (count(DISTINCT b.c_entrust_direction)= 2) THEN min(tr.en_hg_ratio) * 100
			ELSE CASE
				WHEN (count(DISTINCT b.en_price1) = 1) THEN min(b.en_price1)
				ELSE -1
			END
		END en_price1,
		CASE
			WHEN (count (DISTINCT f.C_BONDACCOUNT_TYPE)<2 ) THEN min(f.C_BONDACCOUNT_TYPE)
			ELSE ''混合''
		END C_BONDACCOUNT_TYPE,
		min(a.l_basecombi_id) l_basecombi_id,
		CASE
			WHEN min(a.c_busin_class) IN (''5'', ''A'')
			AND min(b.c_entrust_direction) = ''z'' THEN to_char(min(b.en_price1))
			ELSE decode(count(DISTINCT b.c_fund_bonus_type), 1, min(b.c_fund_bonus_type), 0, min(b.c_fund_bonus_type), ''混合'')
		END c_fund_bonus_type,
		CASE
			WHEN min(a.c_busin_class) = ''f''
			AND count(DISTINCT b.c_entrust_direction) = 2 THEN 
             min(nvl(tr.en_instr_balance, 0)/ 100)
			WHEN (min(a.c_busin_class) = ''r'')
			AND (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
             min(b.l_amount)
			ELSE              
             sum(b.l_amount)
		END l_amount,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
             min(b.l_amount)
			ELSE 
           sum(b.l_amount)
		END ) l_calrate_amount,
		CASE
			WHEN min(a.c_busin_class) = ''f''
			AND count(DISTINCT b.c_entrust_direction) = 2 THEN 
           min(nvl(tr.en_instr_balance, 0))
			ELSE decode(count(DISTINCT c.vc_trade_currency_no), 
                  1, sum(b.en_balance), decode(count(DISTINCT f.vc_currency_no), 
                         1, (sum(b.en_balance * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /  
                                         decode(g.l_unit_amount,   
                                                0,                 
                                                1,                 
                                                g.l_unit_amount),  
                                         1))),                     
                         (sum(b.en_balance * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                         decode(gg.l_unit_amount,  
                                                0,                 
                                                1,                 
                                                gg.l_unit_amount), 
                                         1)))))
		END en_balance,
		decode(min(b.c_entrust_execute_status), ''3'', ''3'', decode(max(b.c_entrust_execute_status), ''1'', ''1'', ''2'')) c_entrust_execute_status,
		decode(min(a.c_deal_execute_flag), ''1'', 
 decode(min(b.c_deal_execute_status), ''3'', ''3'', decode(max(b.c_deal_execute_status), ''1'', ''1'',
 decode(max(b.c_deal_execute_status), ''4'', ''4'', ''2''))), 
 decode(min(b.c_entrust_execute_status), ''3'', ''3'', decode(max(b.c_entrust_execute_status), ''1'', ''1'', ''2''))) c_deal_execute_status,
		min(a.c_owner_bailtype) c_owner_bailtype,
		min(a.c_rival_bailtype) c_rival_bailtype,
		min(o.vc_tel_no) vc_tel_no ,
		nvl(decode(count(DISTINCT c.vc_trade_currency_no), 1, 0, count(DISTINCT f.vc_currency_no)), 0) l_CurrencyCount ,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN
   min(c.vc_ric_code)
			ELSE
   ''混合''
		END vc_ric_code,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN

   min(c.vc_bloomberg_code)
			ELSE
   ''混合''
		END vc_bloomberg_code,
		CASE
			WHEN (count(DISTINCT nvl(c.l_company_id, ''0'')) = 1) THEN     
     to_char(min(nvl(c.l_company_id, ''0'')))
			ELSE                                                           
     ''-1''
		END vc_issuer_name,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN
   min(c.vc_cusip_code)
			ELSE
   ''混合''
		END vc_cusip_code,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN
   min(c.vc_sedol_code)
			ELSE
   ''混合''
		END vc_sedol_code,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN
   min(c.vc_international_code)
			ELSE
   ''混合''
		END vc_international_code,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
    (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
     min(b.l_today_entrust_amount)
			ELSE 
      sum(b.l_today_entrust_amount)
		END) l_today_entrust_amount,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
    (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
     min(b.l_today_deal_amount)
			ELSE 
      sum(b.l_today_deal_amount)
		END) l_today_deal_amount,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
    (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
     min(b.l_total_entrust_amount + b.l_today_entrust_amount)
			ELSE 
      sum(b.l_total_entrust_amount + b.l_today_entrust_amount)
		END) l_total_entrust_amount,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
    (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
     min(b.l_total_deal_amount + b.l_today_deal_amount)
			ELSE 
      sum(b.l_total_deal_amount + b.l_today_deal_amount)
		END) l_total_deal_amount,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN 
       CASE
				WHEN (min(b.c_entrust_direction) IN (''5'', ''6'', ''15'', ''16'', ''17'', ''18'', ''30'', ''31'', ''35'', ''36'', ''37'', ''38''))
				OR  
             min(b.c_entrust_direction) IN (''50'', ''51'', ''52'', ''53'', ''54'', ''55'', ''56'', ''57'', ''62'', ''63'') THEN 
         (CASE
					WHEN sum(b.en_total_deal_balance + b.en_today_deal_balance) > 0 THEN sum(b.en_total_deal_balance * b.en_cum_avg_price + b.en_today_deal_balance * b.en_day_avg_price) / sum(b.en_total_deal_balance + b.en_today_deal_balance)
					ELSE 0
				END)
				WHEN min(b.c_entrust_direction) IN (''l'', ''M'', ''2p'', ''2q'', ''98'', ''2r'')
				OR  
             min(b.c_entrust_direction) IN (''?'', ''-'', ''*'', ''+'', ''2a'', ''2b'', ''2c'', ''2d'', ''2e'', ''2f'', ''2g'', ''2h'', ''2x'', ''2y'') THEN 
         (CASE
					WHEN sum(b.l_total_deal_amount + b.l_today_deal_amount) > 0 THEN sum(b.l_total_deal_amount * b.en_cum_avg_price + b.l_today_deal_amount * b.en_day_avg_price) / sum(b.l_total_deal_amount + b.l_today_deal_amount)
					ELSE 0
				END)
				WHEN ((min(a.c_busin_class)= ''10'')
				AND (sum(b.l_total_deal_amount + b.l_today_deal_amount) > 0)) THEN sum((b.en_total_deal_balance + b.en_today_deal_balance) / decode(goldparam.contract_unit, 0, 1, goldparam.contract_unit)) / sum(b.l_total_deal_amount + b.l_today_deal_amount)
				WHEN min(b.c_entrust_direction) IN (''V'', ''W'', ''X'', ''Y'') THEN 
         (CASE
					WHEN sum(b.l_total_deal_amount + b.l_today_deal_amount) > 0 THEN 
           CASE
						WHEN min(a.c_busin_class)= ''r'' THEN 
 sum((b.en_total_deal_balance + b.en_today_deal_balance) / decode(s.l_multiplier_unit, 0, 1, s.l_multiplier_unit)) / sum(b.l_total_deal_amount + b.l_today_deal_amount)
						ELSE sum((b.en_total_deal_balance + b.en_today_deal_balance) / decode(e.l_multiple, 0, 1, e.l_multiple)) / sum(b.l_total_deal_amount + b.l_today_deal_amount)
					END
					ELSE 0
				END)
				ELSE   
         (CASE
					WHEN sum(b.l_total_deal_amount + b.l_today_deal_amount) > 0 THEN sum(b.en_total_deal_balance + b.en_today_deal_balance) / sum(b.l_total_deal_amount + b.l_today_deal_amount)
					ELSE 0
				END)
			END
			ELSE     
       -1
		END en_avg_price,
		sum(b.en_today_deal_balance) en_today_deal_balance,
		sum(b.en_today_entrust_balance) en_today_entrust_balance,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) = 1) THEN 
       CASE
				WHEN min(b.c_entrust_direction) IN (''5'', ''6'', ''15'', ''16'', ''17'', ''18'', ''30'', ''31'', ''35'', ''36'', ''37'', ''38'')
				OR  
             min(b.c_entrust_direction) IN (''50'', ''51'', ''52'', ''53'', ''54'', ''55'', ''56'', ''57'', ''62'', ''63'') THEN 
         (CASE
					WHEN sum(b.en_today_deal_balance) > 0 THEN sum(b.en_today_deal_balance * b.en_day_avg_price) / sum(b.en_today_deal_balance)
					ELSE 0
				END)
				WHEN min(b.c_entrust_direction) IN (''l'', ''M'', ''2p'', ''2q'', ''98'', ''2r'')
				OR  
             min(b.c_entrust_direction) IN (''?'', ''-'', ''*'', ''+'', ''2a'', ''2b'', ''2c'', ''2d'', ''2e'', ''2f'', ''2g'', ''2h'', ''2x'', ''2y'') THEN 
         (CASE
					WHEN sum(b.l_today_deal_amount) > 0 THEN sum(b.l_today_deal_amount * b.en_day_avg_price) / sum(b.l_today_deal_amount)
					ELSE 0
				END)
				WHEN ((min(a.c_busin_class)= ''10'')
				AND (sum(b.l_today_deal_amount) > 0)) THEN sum(b.en_today_deal_balance / decode(goldparam.contract_unit, 0, 1, goldparam.contract_unit)) / sum(b.l_today_deal_amount)
				WHEN min(b.c_entrust_direction) IN (''V'', ''W'', ''X'', ''Y'') THEN 
         CASE
					WHEN sum(b.l_today_deal_amount) > 0 THEN 
            CASE
						WHEN min(a.c_busin_class)= ''r'' THEN 
 sum(b.en_today_deal_balance / decode(s.l_multiplier_unit, 0, 1, s.l_multiplier_unit)) / sum(b.l_today_deal_amount)
						ELSE sum(b.en_today_deal_balance / decode(e.l_multiple, 0, 1, e.l_multiple)) / sum(b.l_today_deal_amount)
					END
					ELSE 0
				END
				ELSE   
         CASE
					WHEN sum(b.l_today_deal_amount) > 0 THEN sum(b.en_today_deal_balance) / sum(b.l_today_deal_amount)
					ELSE 0
				END
			END
			ELSE     
       -1
		END en_today_avg_price,
		decode(count(DISTINCT c.vc_trade_currency_no),                             
                      1,                                             
                      (sum(CASE                                      
                             WHEN d.c_fund_direction = ''1'' THEN    
                              -1 * b.en_balance                      
                             WHEN d.c_fund_direction = ''2'' THEN    
                              b.en_balance                           
                             ELSE                                    
                              0                                      
                           END)),                                    
                      decode(count(DISTINCT f.vc_currency_no),       
                             1,                                      
                             (sum(CASE                               
                                    WHEN d.c_fund_direction = ''1'' THEN                  
                                     -1 * b.en_balance *                                  
                                     nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN   
                                         g.en_bid_price ELSE g.en_mid_price END /        
                                         decode(g.l_unit_amount, 0, 1, g.l_unit_amount),  
                                         1)                                               
                                    WHEN d.c_fund_direction = ''2'' THEN                  
                                     b.en_balance *                                       
                                     nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN   
                                         g.en_ask_price ELSE g.en_mid_price END /         
                                         decode(g.l_unit_amount, 0, 1, g.l_unit_amount),  
                                         1)                                               
                                    ELSE                                                  
                                     0                                                    
                                  END)),                                                  
                             (sum(CASE                                                    
                                    WHEN d.c_fund_direction = ''1'' THEN                  
                                     -1 * b.en_balance *                                  
                                                                                          
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN          
                                  gg.en_bid_price ELSE gg.en_mid_price END /              
                                         decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount),
                                         1)                                               
                                    WHEN d.c_fund_direction = ''2'' THEN                  
                                     b.en_balance *                                       
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN          
                                  gg.en_ask_price ELSE gg.en_mid_price END /              
                                         decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount),
                                         1)                                               
                                    ELSE                                                  
                                     0                                                    
                                  END)))) en_balance1,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
    (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
     min(b.l_amount - b.l_total_entrust_amount - b.l_today_entrust_amount)
			ELSE 
      trunc(decode(min(a.c_stock_target_type), ''1'', 
            sum(decode(nvl(b.en_balance, 0), 0, 0,(nvl(b.en_balance, 0) - 
            b.en_total_entrust_balance - b.en_today_entrust_balance) / decode(decode(nvl(b.en_fact_price, 0), 0, c.en_last_price, b.en_fact_price), 0, 1, decode(nvl(b.en_fact_price, 0), 0, c.en_last_price, b.en_fact_price)))), 
            sum(b.l_amount - b.l_total_entrust_amount - b.l_today_entrust_amount)))
		END) undoentrustamount,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
    (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
     min(b.l_amount - b.l_total_deal_amount - b.l_today_deal_amount)
			ELSE 
     trunc(decode(min(a.c_stock_target_type), ''1'', 
            sum(decode(nvl(b.en_balance, 0), 0, 0,(nvl(b.en_balance, 0) - 
            b.en_total_deal_balance - b.en_today_deal_balance) / decode(decode(nvl(b.en_fact_price, 0), 0, c.en_last_price, b.en_fact_price), 0, 1, decode(nvl(b.en_fact_price, 0), 0, c.en_last_price, b.en_fact_price)))), 
            sum(b.l_amount - b.l_total_deal_amount - b.l_today_deal_amount)))
		END) undodealamount,
		CASE
			WHEN (count(DISTINCT b.en_profit_ratio) = 1) THEN min(b.en_profit_ratio)* 100
			ELSE -1
		END en_profit_ratio,
		CASE
			WHEN (count(DISTINCT nvl(b.c_yield_ratio_type, ''-1'')) = 1) THEN min(nvl(b.c_yield_ratio_type, ''-1''))
			ELSE ''0''
		END c_yield_ratio_type,
		min(br.vc_broker_name) vc_broker_no,
		CASE
			WHEN (count(DISTINCT (nvl(b.l_hg_days, 0)))= 1) THEN 
           CASE
				WHEN nvl(min(b.l_hg_days), 0) = 0 THEN min(a.l_hg_days)
				ELSE min(b.l_hg_days)
			END
			ELSE -1
		END l_hg_days,
		CASE
			WHEN min(a.c_busin_class)= ''7'' THEN decode( min(br.vc_broker_no), '''', ''全部'', min(br.vc_broker_name))
			WHEN (min(a.c_busin_class) = ''B''
			AND min(b.vc_inter_code)<> ''IBD871YH'')
			OR (min(a.c_busin_class) = ''d'') THEN min(bk.vc_bank_name)
			ELSE CASE
				WHEN (count(DISTINCT b.l_trade_rival_no)<= 1) THEN min(trd.vc_name)
				ELSE ''混合''
			END
		END vc_trade_rival_name,
		CASE
			WHEN (count(DISTINCT b.l_trade_rival_no)<= 1) THEN min(b.l_trade_rival_no)
			ELSE -1
		END l_trade_rival_no,
		CASE
			WHEN (count(DISTINCT b.l_settle_speed)= 1) THEN min(b.l_settle_speed)
			ELSE -2
		END l_settle_speed,
		CASE
			WHEN (count(DISTINCT nvl(b.c_first_settle_type, ''!''))= 1) THEN nvl(min(b.c_first_settle_type), ''!'')
			ELSE ''-''
		END c_first_settle_type,
		CASE
			WHEN (count(DISTINCT b.l_first_settle_date)= 1) THEN min(b.l_first_settle_date)
			ELSE -2
		END l_first_settle_date,
		CASE
			WHEN (count(DISTINCT nvl(b.c_second_settle_type, ''!''))= 1) THEN nvl(min(b.c_second_settle_type), ''!'')
			ELSE ''-''
		END c_second_settle_type,
		CASE
			WHEN (count(DISTINCT b.l_second_settle_date)= 1) THEN min(b.l_second_settle_date)
			ELSE -2
		END l_second_settle_date,
		min(a.c_require_origin) c_require_origin,
		min(a.c_purpose_type) c_purpose_type,
		min(a.c_target_type) c_target_type,
		min(a.en_target_value) en_target_value,
		min(a.c_trade_reason) c_trade_reason,
		(CASE
			WHEN (min(a.c_busin_class) = ''r'')
			AND 
          (min(b.c_entrust_direction) = ''3i''
			OR min(b.c_entrust_direction) = ''3j'') THEN 
           min(b.l_today_entrust_amount - b.l_today_deal_amount)
			ELSE 
            sum(b.l_today_entrust_amount - b.l_today_deal_amount)
		END) l_entrust_undeal_amount,
		CASE
			WHEN (count(DISTINCT b.c_invest_type) = 1) THEN min(b.c_invest_type)
			ELSE ''0''
		END c_invest_type,
		min(a.l_direct_date) l_direct_date,
		min(a.l_direct_time) l_direct_time,
		min(a.c_busin_class) c_busin_class,
		min(a.l_direct_operator) l_direct_operator,
		min(a.l_direct_instead_operator) l_direct_instead_operator,
		min(a.l_begin_date) l_begin_date,
		min(a.l_end_date) l_end_date,
		min(a.l_begin_time) l_begin_time,
		min(a.l_end_time) l_end_time,
		min(a.c_paystock_mode) c_paystock_mode,
		min(a.l_index_daily_modify) l_index_daily_modify,
		min(a.c_instruction_status) c_instruction_status,
		max(c.c_market_no) c_max_market_no,
		CASE
			WHEN (count(DISTINCT c.c_market_no) = 1) THEN min(c.c_market_no)
			ELSE '' ''
		END c_market_no,
		min(a.l_date) l_date,
		min(a.l_index_modify_instruction) l_index_modify_instruction,
		min(a.c_instruction_type) c_instruction_type,
		min(ww.c_status) c_status,
		min(nvl(a.C_DIRECT_APPROVE_STATUS, ''2'')) C_DIRECT_APPROVE_STATUS,
		min(a.L_INVEST_ADVISER) L_INVEST_ADVISER ,
		min(a.vc_assess_result) vc_assess_result,
		min(a.vc_summary) vc_summary,
		min(a.vc_summary2) vc_summary2,
		min(a.l_operator_no) l_operator_no,
		min(a.c_approve_status) c_approve_status,
		min(a.c_dispense_status) c_dispense_status,
		min(nvl(a.C_CANCEL_APPROVE_STATUS, ''2'')) C_CANCEL_APPROVE_STATUS,
		min(a.l_approve_time) l_approve_time,
		min(a.l_approve_operator) l_approve_operator,
		min(a.l_dispense_time) l_dispense_time,
		min(a.l_dispense_operator) l_dispense_operator,
		min(a.vc_approve_refuse_reason) vc_approve_refuse_reason,
		min(a.vc_dispense_refuse_reason) vc_dispense_refuse_reason,
		min(a.l_modify_date) l_modify_date,
		min(a.l_modify_time) l_modify_time,
		min(a.l_modify_operator) l_modify_operator,
		min(a.l_cancel_date) l_cancel_date,
		min(a.l_cancel_time) l_cancel_time,
		min(a.l_cancel_operator) l_cancel_operator,
		min(a.vc_modify_reason) vc_modify_reason,
		min(a.vc_cancel_reason) vc_cancel_reason,
		min(a.c_stock_target_type) c_stock_target_type,
		min(a.c_instruction_level) c_instruction_level,
		CASE
			WHEN (count(DISTINCT c.vc_trade_currency_no) = 1) THEN min(c.vc_trade_currency_no)
			ELSE '' ''
		END vc_currency_no,
		min(nvl(a.c_lock_flag, ''0'')) c_lock_flag,
		(CASE
			WHEN (count (DISTINCT c.c_asset_class)= 1)
			AND
        (count(DISTINCT b.en_price1) = 1)
			AND
        (count(DISTINCT nvl(b.en_interest, 0)) = 1)
			AND
        (count(DISTINCT b.c_entrust_direction) = 1)
			AND    
        (instr(''T,U,A,B,N,1k,0'', min(b.c_entrust_direction))= 0)
			AND (min(c.c_asset_class)= ''3'')
			AND
        (count(DISTINCT nvl(p.c_net_price, ''0''))= 1) THEN
        CASE
				WHEN min(c.c_stock_property)= ''1''
				AND min(b.en_fact_price)= 0
				AND instr(''1,3'', min(b.c_entrust_direction)) <> 0 THEN
               min(decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price)+ b.en_interest)
				WHEN min(c.c_stock_property)= ''1''
				AND min(b.en_fact_price)= 0
				AND instr(''2,4'', min(b.c_entrust_direction)) <> 0 THEN
               min(decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price)+ b.en_interest)
				ELSE decode(min( nvl(p.c_net_price, ''0'')), ''0'', min(b.en_price1), min(decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price))+ min(b.en_interest))
			END
			ELSE -2
		END)
en_fullprice,
		(CASE
			WHEN (count(DISTINCT c.c_asset_class) = 1)
			AND                   
          (count(DISTINCT b.en_price1) = 1)
			AND                      
          (count(DISTINCT nvl(b.en_interest, 0)) = 1)
			AND            
          (count(DISTINCT nvl(b.c_entrust_direction, 0)) = 1)
			AND    
          (min(c.c_asset_class) = ''3'')
			AND                         
          (instr(''T,U,A,B,N,1k,0'', min(b.c_entrust_direction)) = 0)
			AND 
          (count(DISTINCT nvl(p.c_net_price, ''0'')) = 1) THEN       
          CASE
				WHEN min(c.c_stock_property)= ''1''
				AND min(b.en_fact_price)= 0
				AND instr(''1,3'', min(b.c_entrust_direction)) <> 0 THEN
            decode(count(DISTINCT c.vc_trade_currency_no), 1, sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price), decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price) + (b.en_interest)) * b.l_amount), 
             decode(count(DISTINCT f.vc_currency_no), 1, sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price), decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price) + (b.en_interest)) * b.l_amount *  
                 nvl(g.en_mid_price / decode(g.l_unit_amount, 0, 1, g.l_unit_amount), 1)), sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price), decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price) + (b.en_interest)) * b.l_amount * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                   decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                     decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount), 1))))
				WHEN min(c.c_stock_property)= ''1''
				AND min(b.en_fact_price)= 0
				AND instr(''2,4'', min(b.c_entrust_direction)) <> 0 THEN
              decode(count(DISTINCT c.vc_trade_currency_no), 1, sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price), decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price) + (b.en_interest)) * b.l_amount), 
               decode(count(DISTINCT f.vc_currency_no), 1, sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price), decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price) + (b.en_interest)) * b.l_amount *  
                nvl(g.en_mid_price / decode(g.l_unit_amount, 0, 1, g.l_unit_amount), 1)), sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price), decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price) + (b.en_interest)) * b.l_amount * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                   decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                        decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount), 1))))
				ELSE decode(count(DISTINCT c.vc_trade_currency_no),                       
             1,                                                      
             sum(decode((nvl(p.c_net_price, ''0'')),                 
                        ''0'',                                       
                        decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price),                           
                        decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price) + (b.en_interest)) *       
                 b.l_amount),                                        
             decode(count(DISTINCT f.vc_currency_no),                
                    1,                                               
                    sum(decode((nvl(p.c_net_price, ''0'')),          
                               ''0'',                                
                               decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price),                    
                               decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price) + (b.en_interest)) *
                        b.l_amount * nvl(g.en_mid_price /            
                                         decode(g.l_unit_amount,     
                                                0,                   
                                                1,                   
                                                g.l_unit_amount),    
                                         1)),                        
                    sum(decode((nvl(p.c_net_price, ''0'')),          
                               ''0'',                                
                               decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price),                    
                               decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price) + (b.en_interest)) *
                          b.l_amount * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                         decode(gg.l_unit_amount,    
                                                0,                   
                                                1,                   
                                                gg.l_unit_amount),   
                                         1))))
			END
			ELSE                                                            
     -2
		END) en_fullbalance,
		decode(count(DISTINCT c.vc_trade_currency_no),                      
                    1,                                         
                     sum(b.en_today_entrust_balance),          
                     decode(count(DISTINCT f.vc_currency_no),  
                            1,                                 
                            (sum(b.en_today_entrust_balance *  
                                 nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /          
                                     decode(g.l_unit_amount, 0, 1, g.l_unit_amount),  
                                     1))),                     
                            (sum(b.en_today_entrust_balance *  
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                     decode(gg.l_unit_amount,  
                                            0,                 
                                            1,                 
                                            gg.l_unit_amount), 
                                     1))))) en_todayentrust_balance,
		decode(count(DISTINCT c.vc_trade_currency_no ),    
                1,                           
                 sum(b.en_total_entrust_balance + b.en_today_entrust_balance), 
                 decode(count(DISTINCT f.vc_currency_no),  
                        1,                                 
                        (sum((b.en_total_entrust_balance + 
                             b.en_today_entrust_balance) * 
                             nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /          
                                 decode(g.l_unit_amount, 0, 1, g.l_unit_amount), 
                                1))),                       
                        (sum((b.en_total_entrust_balance +  
                             b.en_today_entrust_balance) *  
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                 decode(gg.l_unit_amount,   
                                        0,                  
                                        1,                  
                                        gg.l_unit_amount),  
                                 1))))) en_totalentrust_balance,
		decode(count(DISTINCT c.vc_trade_currency_no),  
                 1,                        
                 sum(b.en_total_deal_balance + b.en_today_deal_balance), 
                 decode(count(DISTINCT f.vc_currency_no ),                
                        1,                                               
                        (sum((b.en_total_deal_balance + b.en_today_deal_balance) * 
                             nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /                                  
                                 decode(g.l_unit_amount, 0, 1, g.l_unit_amount),   
                                 1))),                                             
                        (sum((b.en_total_deal_balance + b.en_today_deal_balance) * 
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                 decode(gg.l_unit_amount,     
                                        0,                    
                                        1,                    
                                        gg.l_unit_amount),    
                                 1))))) en_totaldeal_balance,
		decode(count(DISTINCT c.vc_trade_currency_no),     
                 1,                           
                 sum(b.en_today_deal_balance),
                 decode(count(DISTINCT f.vc_currency_no),  
                        1,                                 
                        (sum((b.en_today_deal_balance) *   
                             nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /          
                                 decode(g.l_unit_amount, 0, 1, g.l_unit_amount), 
                                 1))),                     
                        (sum((b.en_today_deal_balance) *   
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                 decode(gg.l_unit_amount,  
                                        0,                 
                                        1,                 
                                        gg.l_unit_amount), 
                                 1))))) en_todaydeal_balance,
		decode(count(DISTINCT nvl(c.en_avg_price, 0)), 1, min(nvl(c.en_avg_price, 0)),-1) market_avg_price,
		decode(count(DISTINCT b.vc_inter_code), 1,
     decode(nvl(sum(h.l_valid_deal_amount), 0),     
            0,                                        
            0,                                        
            nvl(sum(h.en_valid_deal_balance), 0) /      
            sum(h.l_valid_deal_amount)),-1) en_valid_deal_price,
		decode(count(DISTINCT b.vc_inter_code), 1,                     
     nvl(sum(h.en_valid_deal_balance), 0),-1) en_valid_deal_balance,
		decode(count(DISTINCT b.vc_inter_code), 1,                     
     nvl(sum(h.l_valid_deal_amount), 0),-1) l_valid_deal_amount,
		decode(count(DISTINCT b.vc_inter_code), 1,
     decode(nvl(sum(h.l_cplt_valid_deal_amount), 0),   
            0,                                        
            0,                                        
            nvl(sum(nvl(b.l_today_entrust_amount, 0)), 0) / 
            sum(h.l_cplt_valid_deal_amount) * 100),-1) en_valid_deal_percent,
		decode(count(DISTINCT b.vc_inter_code), 1,
     decode(nvl(sum(h.l_end_deal_amount), 0),   
            0,                                        
            0,                                        
            nvl(sum(nvl(b.l_today_deal_amount, 0)), 0) / 
            sum(h.l_end_deal_amount) * 100),-1) en_market_deal_percent,
		CASE
			WHEN (count(DISTINCT b.vc_other_inter_code) = 1) THEN     
        min(b.vc_other_inter_code)
			ELSE                                                      
        '' ''
		END vc_other_inter_code,
		CASE
			WHEN (count(DISTINCT b.vc_other_inter_code) = 1) THEN     
        min(b.vc_other_inter_code)
			ELSE                                                      
        '' ''
		END vc_other_inter_name,
		CASE
			WHEN (count(DISTINCT b.l_other_fund_id) = 1) THEN         
         min(b.l_other_fund_id)
			ELSE -1
		END l_other_fund_id ,
		CASE
			WHEN (count(DISTINCT b.l_other_combi_id) = 1) THEN        
        min(b.l_other_combi_id)
			ELSE                                                      
        -1
		END l_other_combi_id,
		CASE
			WHEN (count(DISTINCT b.c_other_invest_type) = 1) THEN     
        min(b.c_other_invest_type)
			ELSE                                                      
        ''0''
		END c_other_invest_type,
		CASE
			WHEN (count(DISTINCT b.vc_other_inter_code) = 1) THEN     
       min(b.vc_other_inter_code)
			ELSE '' ''
		END vc_other_market,
		CASE
			WHEN (count(DISTINCT b.c_exceed_flag) = 1) THEN           
        min(b.c_exceed_flag)
			ELSE                                                      
        '' ''
		END c_exceed_flag,
		CASE
			WHEN (count(DISTINCT b.en_fee) = 1) THEN                  
        min(b.en_fee)
			ELSE                                                      
        0
		END en_fee,
		CASE
			WHEN (count(DISTINCT b.l_contract_no) = 1) THEN           
        min(b.l_contract_no)
			ELSE                                                      
        0
		END l_contract_no,
		(CASE
			WHEN (MIN(B.C_BUSIN_CLASS) = ''2''
			OR MIN(B.C_BUSIN_CLASS) = ''19'')
			AND 
(MIN(B.C_ENTRUST_DIRECTION) = ''5''
			OR MIN(B.C_ENTRUST_DIRECTION) = ''6'') THEN 
 MIN(B.EN_BALANCE) + (MIN(B.EN_BALANCE) * MIN(B.EN_PRICE1)/ 100) / 365 *  
 sf_date_diff(min(b.L_FIRST_SETTLE_DATE), min(b.L_SECOND_SETTLE_DATE))
			WHEN MIN(B.C_BUSIN_CLASS) = ''O'' THEN 
 (
			SELECT
				SUM(L_AMOUNT * (EN_PRICE1 + EN_INTEREST))
			FROM
				THISINSTRUCTIONSTOCK
			WHERE
				L_DAILY_INSTRUCTION_NO = A.L_DAILY_INSTRUCTION_NO
				AND L_INDEX_DAILY_MODIFY = A.L_INDEX_DAILY_MODIFY
				AND l_date = A.l_date
				AND C_ENTRUST_DIRECTION IN (''c'', ''d''))
			ELSE -1
		END) DQQSBALANCE,
		decode(count(DISTINCT b.vc_inter_code), 1, decode(min(nvl(c.en_yesterday_close_price, 0)), 0, 0, 
 ((min(nvl(c.en_last_price, 0))-min(nvl(c.en_yesterday_close_price, 0)))/ min(nvl(c.en_yesterday_close_price, 0))* 100.0)), 0) changeratio,
		MIN(NVL(A.C_SPECIAL_FLAG, ''0'')) SSTYPE,
		CASE
			WHEN (MIN(A.C_BUSIN_CLASS) = ''r''
				AND MIN(B.C_ENTRUST_DIRECTION) IN (''V'', ''W'', ''X'', ''Y'')) THEN 
  CASE
				WHEN (COUNT(DISTINCT(NVL(B.C_COVERED, ''0''))) = 1) THEN MIN(nvl(B.C_COVERED, ''0''))
				ELSE ''-1''
			END
			ELSE ''-2''
		END C_COVERED,
		max(b.vc_origin_contract_no) vc_origin_contract_no ,
		max(b.vc_compact_id) vc_compact_id ,
		(CASE
			WHEN (count(DISTINCT c.c_asset_class) = 1)
				AND
                 (count(DISTINCT b.en_price1) = 1)
					AND
                 (count(DISTINCT nvl(b.en_interest, 0)) = 1)
						AND
                 (count(DISTINCT nvl(b.c_entrust_direction, 0)) = 1)
							AND
                 (min(c.c_asset_class) = ''3'')
								AND
                 (instr(''T,U,A,B,N,1k,0'', min(b.c_entrust_direction)) = 0)
									AND
                 (count(DISTINCT nvl(p.c_net_price, ''0'')) = 1) THEN
          CASE
										WHEN min(c.c_stock_property)= ''1''
											AND min(b.en_fact_price)= 0
												AND instr(''1,3'', min(b.c_entrust_direction)) <> 0 THEN
                    sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price), decode(c.en_buy_protective_price, 0, c.en_last_price, c.en_buy_protective_price) + (b.en_interest)) * b.l_amount * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                         decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount), 1))
												WHEN min(c.c_stock_property)= ''1''
													AND min(b.en_fact_price)= 0
														AND instr(''2,4'', min(b.c_entrust_direction)) <> 0 THEN
                    sum(decode((nvl(p.c_net_price, ''0'')), ''0'', decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price), decode(c.en_sale_protective_price, 0, c.en_last_price, c.en_sale_protective_price) + (b.en_interest)) * b.l_amount * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                         decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount), 1))
														ELSE sum(decode((nvl(p.c_net_price, ''0'')),
                               ''0'',
                               decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price),
                               decode(b.en_fact_price, 0, c.en_last_price, b.en_fact_price) + (b.en_interest)) *
                          b.l_amount * nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                         decode(gg.l_unit_amount,
                                                0,
                                                1,
                                                gg.l_unit_amount),
                                         1))
													END
													ELSE
             0
												END) en_fullbalance_sum,
		sum(
                              b.en_balance *
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                  decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount),
                                  1)
                          ) en_balance_sum ,
		sum(
                              b.en_balance *
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END / 
                                  decode(g.l_unit_amount, 0, 1, g.l_unit_amount),
                                  1)
                          ) en_balance_RMB ,
		sum(CASE
                             WHEN d.c_fund_direction = ''1'' THEN
                              -1 * b.en_balance *

                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                  decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount),
                                  1)
                             WHEN d.c_fund_direction = ''2'' THEN
                              b.en_balance *
                              nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END / 
                                  decode(gg.l_unit_amount, 0, 1, gg.l_unit_amount),
                                  1)
                             ELSE
                              0
                           END) en_balance1_sum,
		sum((b.en_today_deal_balance) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END /
                               decode(gg.l_unit_amount,
                                      0,
                                      1,
                                      gg.l_unit_amount),
                               1)) en_todaydeal_balance_sum,
		sum((b.en_today_deal_balance) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /
                               decode(g.l_unit_amount,
                                      0,
                                      1,
                                      g.l_unit_amount),
                               1)) en_todaydeal_balance_RMB,
		sum((b.en_balance - (b.en_today_deal_balance + b.en_total_deal_balance)) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', g.en_bid_price, ''2'', g.en_ask_price, g.en_mid_price) ELSE g.en_mid_price END /
                               decode(g.l_unit_amount,
                                      0,
                                      1,
                                      g.l_unit_amount),
                               1)) en_undeal_balance_RMB,
		sum((b.en_balance - (b.en_today_deal_balance + b.en_total_deal_balance)) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END /
                               decode(gg.l_unit_amount,
                                      0,
                                      1,
                                      gg.l_unit_amount),
                               1)) en_undeal_balance_RMB_sum,
		sum((b.en_total_deal_balance + b.en_today_deal_balance) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END /
                               decode(gg.l_unit_amount,
                                      0,
                                      1,
                                      gg.l_unit_amount),
                               1)) en_totaldeal_balance_sum,
		sum((b.en_total_entrust_balance +
                           b.en_today_entrust_balance) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END /
                               decode(gg.l_unit_amount,
                                      0,
                                      1,
                                      gg.l_unit_amount),
                               1)) en_totalentrust_balance_sum,
		sum((b.en_today_entrust_balance) *
                           nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
                                  decode(d.c_fund_direction, ''1'', gg.en_bid_price, ''2'', gg.en_ask_price, gg.en_mid_price) ELSE gg.en_mid_price END /
                               decode(gg.l_unit_amount,
                                      0,
                                      1,
                                      gg.l_unit_amount),
                               1)) en_todayentrust_balance_sum,
		decode(count(DISTINCT f.vc_currency_no), 1, min(f.vc_currency_no), ''混合'') vc_local_currency_no,
		nvl(min(i.l_limit_time), 0) l_limit_time,
		nvl(min(i.l_notify_days), 0) l_notify_days,
		min(i.c_deposit_type) c_deposit_type,
		min(i.c_interest_pay_type) c_interest_pay_type,
		min(i.L_PAY_INTEVAL) L_PAY_INTEVAL,
		min(i.C_PAY_INTEVAL_UNIT) C_PAY_INTEVAL_UNIT,
		min(i.VC_INTER_NO) VC_INTER_NO,
		min(dps.VC_CONTRACT_NO) VC_CONTRACT_NO,
		nvl(min(i.l_draw_date), 0) l_draw_date,
		CASE
			WHEN (count(DISTINCT j.l_asset_id) = 1) THEN              
         min(j.l_asset_id)
			ELSE                                                      
         -1
		END l_asset_id,
		CASE
			WHEN (count(DISTINCT j.l_asset_id) = 1) THEN              
         min(j.l_asset_id)
			ELSE                                                      
         -1
		END asset_id,
		min(b.c_clear_mode) c_clear_mode,
		min(b.c_institution_type) c_institution_type,
		CASE
			WHEN (min(b.c_entrust_direction) = ''P'') THEN
    (CASE
				WHEN min(k.en_estimatecash) > 0 THEN
    nvl(sum(b.l_amount / k.l_report_unit * k.en_estimatecash), 0)
				ELSE 0
			END)
			ELSE(CASE WHEN min(k.en_estimatecash) < 0 THEN
   nvl(sum(b.l_amount / k.l_report_unit * k.en_estimatecash *-1), 0)
  ELSE 0 end)
		END en_estimatecash,
		min(nvl(b.c_clear_type, ''0'')) c_clear_type ,
		nvl(sum(l.en_balance), 0) en_etf_instead_balance,
		nvl(min(i.en_rate), 0) en_rate ,
		CASE WHEN (min(a.c_source) IN (''2'', ''3'')) THEN min(a.vc_source_no) 
		ELSE '''' END vc_schema_no,
		nvl(min(i.c_limit_unit), ''3'') c_limit_unit ,
		min(a.c_etf_auto) c_etf_auto,
		min(a.vc_source_no) vc_external_no ,
		nvl(min(a.c_operator_assess), ''1'') c_operator_assess,
		nvl(min(a.c_branch_deal_status), ''0'') c_branch_deal_status,
		nvl(min(a.c_branch_status), ''0'') c_branch_status,
		min(a.vc_branch_fail_reason) vc_branch_fail_reason,
		nvl(min(a.c_cancel_branch_status), ''0'') c_cancel_branch_status,
		nvl(min(a.c_cancel_branch_deal_status), ''0'') c_cancel_branch_deal_status,
		min(b.vc_engaged_no) vc_engaged_no,
		min(b.VC_RIVAL_SEAT) VC_RIVAL_SEAT,
		min(b.vc_rival_holder) vc_rival_holder,
		sum(b.en_earnest_balance) en_earnest_balance,
		min(nvl(a.c_oper_flag, 0)) c_oper_flag,
		min(nvl(a.l_approve_busin_date, a.l_date)) l_approve_busin_date,
		min(a.vc_adviser_station) vc_adviser_station,
		min(tswaption.c_option_type) c_option_type ,
		CASE
			WHEN (min(b.c_entrust_direction) IN (''V'', ''X'')
				AND 
     ((min(A.C_BUSIN_CLASS) IN(''4'', ''z'', ''i''))
					OR (min(A.C_BUSIN_CLASS) IN(''k'')
						AND min(b.C_CASH_CONTROL_TYPE) <> ''N''))
					AND 
     min(c.c_market_no) IN(''3'', ''4'', ''7'', ''9'', ''k'', ''i'')) THEN 
     sum((b.L_AMOUNT - b.L_TODAY_ENTRUST_AMOUNT - b.L_TOTAL_ENTRUST_AMOUNT) * decode(b.EN_PRICE1, 0, c.en_last_price, b.EN_PRICE1)* 
     decode(e.l_multiple, 0, 1, e.l_multiple) 
    * sf_get_deposit_ratio(a.l_fund_id, 
                          a.l_basecombi_id, 
                          b.c_invest_type, 
                          b.vc_inter_code, 
                          decode(b.c_entrust_direction, ''V'', ''1'', ''X'', ''2''), 
                            b.vc_stockholder_id))
		END EN_FUTURE_BALANCE,
		decode (count(DISTINCT nvl(b.c_trade_type, ''0'') ),
		1,
		min(nvl(b.c_trade_type, ''0'')),
		''-1'') c_trade_type,
		min(a.VC_TRADE_FEEDBACK) VC_TRADE_FEEDBACK,
		min(a.L_FEEDBACK_DATE) L_FEEDBACK_DATE,
		min(a.L_FEEDBACK_TIME) L_FEEDBACK_TIME,
		min(to_char(a.D_DATETIME)) D_DATETIME,
		to_char(max(nvl(D_DEAL_COMPLETE_DATE, '''')), ''hh24:mi:ss'') D_DEAL_COMPLETE_DATE,
		CASE
			WHEN (count(DISTINCT c.c_stock_type) = 1) THEN min(c.c_stock_type)
			ELSE '' ''
		END c_stock_type,
		CASE
			WHEN (count(DISTINCT nvl(c.vc_mixed_type, ''!'')) = 1) THEN min(c.vc_mixed_type)
			ELSE '' ''
		END vc_mixed_type,
		min(A.L_ADVISE_ID) L_ADVISE_ID,
		min(nvl(A.l_crmw_batch_serial_no, 0)) l_crmw_batch_serial_no,
		min(a.L_FEEDBACK_STATUS) L_FEEDBACK_STATUS,
		min(p.c_trustee) c_trustee,
		min(c.c_asset_class) c_asset_class,
		nvl(min(sf_get_sppi_info(b.l_fund_id, b.l_basecombi_id, c.c_market_no, c.c_stock_type, b.vc_inter_code, c.c_asset_class, ''1'')), ''0'') C_PASS_SPPI_TEST ,
		nvl(min(cu.vc_custom_class), ''!'') vc_custom_class,
		min(a.C_QUOTE_TYPE) C_QUOTE_TYPE,
		decode(count(DISTINCT nvl(b.L_AFFILIATION, 0)), 1, nvl(min(tl.VC_LABEL_FULL_NAME), ''''), ''混合'' ) vc_tradePurpose ,
		decode(count(DISTINCT nvl(b.L_OTHER_AFFILIATION, 0)), 1, nvl(min(tm.VC_LABEL_FULL_NAME), ''''), ''混合'' ) vc_otherTradePurpose ,
		min(b.VC_RIVALMEMBER_ID) VC_RIVALMEMBER_ID,
		min(b.VC_RIVALINVESTOR_ID) VC_RIVALINVESTOR_ID,
		min(b.VC_RIVALINVESTOR_NAME) VC_RIVALINVESTOR_NAME,
		min(b.VC_RIVALINVESTOR_TYPE) VC_RIVALINVESTOR_TYPE,
		min(b.c_allredm_flag) c_allredm_flag,
		min(b.vc_busin_flag_no) vc_busin_flag_no,
		min(a.C_SELF_MARKET) C_SELF_MARKET,
		min(a.C_RIVAL_MARKET) C_RIVAL_MARKET,
		min(a.C_IS_INTERCONNECTION) C_IS_INTERCONNECTION,
		min(decode(ascii(a.C_BUSINESS_FINISH_FLAG), 0, ''0'', nvl(a.C_BUSINESS_FINISH_FLAG, ''0''))) C_BUSINESS_FINISH_FLAG,
		min(a.c_dispute_resolutio) c_dispute_resolutio,
		min(a.c_pledged_replace_type) c_pledged_replace_type,
		min(b.l_grace_period) l_grace_period,
		min(b.c_disposal_flag) c_disposal_flag ,
		min(a.vc_basket_no) vc_basket_no,
		min(a.c_buyout_bonds_flag) c_buyout_bonds_flag,
		min(b.c_cash_settle_type) c_cash_settle_type,
		min(b.vc_report_seat) vc_report_seat,
		min(b.vc_stockholder_id) vc_stockholder_id,
		b.c_entrust_direction,
		b.c_position_flag,
		CASE
			WHEN (count(DISTINCT b.vc_inter_code) <= 1) THEN min(c.en_last_price)
			ELSE -1
		END en_last_price,
		nvl(min(a.vc_draft_enable), '''') vc_draft_enable,
		min(b.vc_rate_type) vc_rate_type,
		min(b.vc_rate_code) vc_rate_code,
		min(nvl(a.c_assistant_approve_status, ''2'')) c_assistant_approve_status,
		min(nvl(a.vc_assistant_approve_reason, '''')) vc_assistant_approve_reason,
		min(nvl(a.l_assistant_approve_operator, 0)) l_assistant_approve_operator ,
		min(b.vc_combistrategy_code) vc_combistrategy_code ,
		'''' vc_combistrategy_name,
		max(nvl(b.c_entrust_cancel_status, ''0'')) c_entrust_cancel_status,
		max(nvl(b.c_deal_cancel_concurrent, ''0'')) c_deal_cancel_concurrent,
		min(nvl(a.l_busin_direct_date, a.l_direct_date)) l_busin_direct_date,
		CASE
			WHEN (min(A.C_BUSIN_CLASS) IN(''I'', ''E''))
			AND (min(b.c_entrust_direction) IN (''15'', ''16'', ''30'', ''31'')) THEN  
 sum(round(b.en_balance * b.en_price1 * a.l_hg_days / 365 / 100, 2) + b.en_balance)
			WHEN (( min(A.C_BUSIN_CLASS) IN (''I'', ''E''))
				AND ( min(b.c_entrust_direction) IN (''17'', ''18'', ''35'', ''36'', ''37'', ''38''))) THEN 
 sum(b.en_balance)
			ELSE -1
		END en_expire_balance,
		CASE
			WHEN (count(DISTINCT b.l_redeem_liquidate)= 1) THEN min(b.l_redeem_liquidate)
			ELSE -2
		END l_redeem_liquidate,
		sum( nvl(b.en_risk_ggt, 0) *
   nvl(CASE WHEN c.c_market_no IN (''n'', ''o'') THEN 
          gg.en_ask_price ELSE gg.en_mid_price END /
       decode(gg.l_unit_amount,
              0,
              1,
              gg.l_unit_amount),
       1)) en_risk_ggt_sum,
		sum( nvl(b.en_risk_ggt, 0)) en_risk_ggt,
		min(nvl(tii.vc_institution_name, ''0'')) vc_institution_name,
		CASE
			WHEN (count(DISTINCT nvl(f.vc_fund_managers, ''-1'')) = 1) THEN Max(f.vc_fund_managers)
			ELSE ''-1''
		END vc_fund_managers,
		min(nvl(b.vc_invest_advise_no, '''')) vc_invest_advise_no,
		min(nvl(b.vc_invest_advise_org, '''')) vc_invest_advise_org,
		min(b.en_replace_balance) en_replace_balance ,
		'''' c_need_repo ,
		decode(count(DISTINCT c.VC_TRADE_CURRENCY_NO), 1, min(c.VC_TRADE_CURRENCY_NO), decode(count(DISTINCT f.vc_currency_no ), 1 , min(f.vc_currency_no), ''CNY'' )) sNowCurrencyNo
	FROM
		thisstockinfo c,
		thiscurrencyrate g,
		thiscurrencyrate gg,
		tmarketinfo m ,
		tbroker br,
		THISPASSWAYEXECUTESTATUS WW,
		tbankinfo bk,
		ttraderival trd,
		toperator o,
		thisbondproperty p,
		(
		SELECT
			z.l_daily_instruction_no,
			z.l_index_daily_modify,
			z.l_basecombi_id,
			z.vc_inter_code,
			z.c_entrust_direction,
			z.c_invest_type,
			z.l_date ,
			sum(z.l_cplt_valid_deal_amount) l_cplt_valid_deal_amount,
			sum(z.l_end_deal_amount) l_end_deal_amount,
			sum(z.l_valid_deal_amount) l_valid_deal_amount,
			sum(z.en_valid_deal_balance) en_valid_deal_balance
		FROM
			thisinstructionmarketinfo z
		WHERE
			z.l_date >= sf_get_tradedate(sf_init_date(),''-1'',''2'',''0'')
			AND z.l_date <= sf_get_tradedate(sf_init_date(),''-1'',''2'',''0'')
		GROUP BY
			z.L_DAILY_INSTRUCTION_NO,
			z.L_INDEX_DAILY_MODIFY,
			z.L_BASECOMBI_ID,
			z.VC_INTER_CODE,
			z.c_entrust_direction,
			z.c_invest_type,
			z.l_date) h,
		tcombi j,
		tentrustdirection d,
		thisfuturesinfo e,
		thisoptionproperty s,
		tfundinfo f,
		ThisInstructionDepositDetail i,
		(
		SELECT
			*
		FROM
			ttreatyhgdetail
	UNION
		SELECT
			*
		FROM
			thistreatyhgdetail) tr,
		(
		SELECT
			et.l_date l_date,
			et.c_market_no c_market_no,
			et.vc_etf_code vc_etf_code,
			min(et.l_report_unit) l_report_unit,
			min(et.en_estimatecash) en_estimatecash,
			max(et.c_exec_type) c_exec_type,
			max(et.c_etf_type) c_etf_type
		FROM
			thisetfbasicinfo et
		GROUP BY
			et.c_market_no,
			et.vc_etf_code,
			et.l_date ) k,
		(
		SELECT
			sum(en_balance) en_balance,
			l_daily_instruction_no,
			l_index_daily_modify,
			l_date
		FROM
			thisinstructionstock
		WHERE
			c_amount_balance_flag = ''4''
		GROUP BY
			l_daily_instruction_no,
			l_index_daily_modify,
			l_date) l,
		thisinstruction a,
		thisinstructionstock b,
		tlabelinfo tl,
		tlabelinfo tm,
		thisinstructionprofitswap tswap,
		thisinstructionswaption tswaption,
		tinstitutioninfo tii ,
		TDEPOSITCONTRACT dps ,
		gold_thiscontractparam goldparam ,
		toutchannelinfo toc,
		tcustomclass cu ,
		taccountgroup t
	WHERE
		a.l_date = b.l_date
		AND a.l_date = c.l_date
		AND b.vc_saleorg_code = toc.vc_channel_code(+)
		AND a.l_operator_no = o.l_operator_no(+)
		AND a.vc_broker_no = br.vc_broker_no(+)
		AND 1 = 1
		AND m.c_market_no = c.c_market_no
		AND DECODE(b.c_busin_class, ''o'', to_char(b.l_contract_no), i.vc_inter_no(+))= i.vc_inter_no(+)
		AND b.l_trade_rival_no = trd.l_rival_id(+)
		AND b.l_trade_rival_no = bk.l_bank_no(+)
		AND g.vc_currency_source = c.vc_trade_currency_no
		AND g.vc_currency_target = f.vc_currency_no
		AND gg.vc_currency_source = c.vc_trade_currency_no
		AND a.l_daily_instruction_no = b.l_daily_instruction_no
		AND a.l_index_daily_modify = b.l_index_daily_modify
		AND b.l_date = i.l_date(+)
		AND b.l_daily_instruction_no = i.l_daily_instruction_no(+)
		AND b.l_index_daily_modify = i.l_index_daily_modify(+)
		AND b.l_basecombi_id = i.l_basecombi_id(+)
		AND a.l_direct_date = tr.l_date(+)
		AND a.l_daily_instruction_no = tr.l_daily_instruction_no(+)
		AND a.l_index_daily_modify = tr.l_index_daily_modify(+)
		AND a.l_daily_instruction_no = ww.l_daily_instruction_no(+)
		AND a.l_index_daily_modify = ww.l_index_daily_modify(+)
		AND b.vc_inter_code = c.vc_inter_code
		AND d.c_entrust_direction = b.c_entrust_direction
		AND p.vc_inter_code(+)= c.vc_inter_code
		AND p.l_date(+) = c.l_date
		AND d.c_market_no = c.c_market_no
		AND b.l_fund_id = f.l_fund_id
		AND b.l_basecombi_id = j.l_combi_id
		AND b.c_amount_balance_flag IN (''0'', ''1'', ''2'')
		AND b.l_daily_instruction_no = h.l_daily_instruction_no(+)
		AND b.l_index_daily_modify = h.l_index_daily_modify(+)
		AND b.l_basecombi_id = h.l_basecombi_id(+)
		AND b.vc_inter_code = h.vc_inter_code(+)
		AND b.c_entrust_direction = h.c_entrust_direction(+)
		AND b.c_invest_type = h.c_invest_type(+)
		AND b.l_date = h.l_date(+)
		AND c.c_market_no = k.c_market_no(+)
		AND c.vc_report_code = k.vc_etf_code(+)
		AND c.l_date = k.l_date(+)
		AND l.l_daily_instruction_no(+) = b.l_daily_instruction_no
		AND l.l_index_daily_modify(+) = b.l_index_daily_modify
		AND l.l_date(+)= b.l_date
		AND a.l_date = tswap.l_date(+)
		AND a.l_daily_instruction_no = tswap.l_daily_instruction_no(+)
		AND a.l_index_daily_modify = tswap.l_index_daily_modify(+)
		AND a.l_date = tswaption.l_date(+)
		AND a.l_daily_instruction_no = tswaption.l_daily_instruction_no(+)
		AND a.l_index_daily_modify = tswaption.l_index_daily_modify(+)
		AND b.L_AFFILIATION = tl.L_SERIAL_NO(+)
		AND b.L_OTHER_AFFILIATION = tm.L_SERIAL_NO(+)
		AND nvl(b.l_institution_code, 0) = tii.l_institution_code(+)
		AND (f.C_DEPT_TYPE <> ''2''
			OR (f.C_DEPT_TYPE = ''2''
				AND a.l_end_date >= a.l_date ))
		AND a.c_source NOT IN (''e'')
		AND i.vc_inter_no = dps.vc_inter_no(+)
		AND (
		SELECT
			count(*)
		FROM
			TOPFUNDRIGHT
		WHERE
			TOPFUNDRIGHT.l_basecombi_id = b.l_basecombi_id
			AND TOPFUNDRIGHT.c_layer = ''3''
			AND TOPFUNDRIGHT.l_operator_no = 1000
			AND instr(TOPFUNDRIGHT.vc_rights, ''1'')>0 ) > 0
		AND c.l_date = k.l_date(+)
		AND c.c_market_no = k.c_market_no(+)
		AND c.vc_report_code = k.vc_etf_code(+)
		AND b.vc_inter_code = cu.vc_inter_code(+)
		AND b.l_org_id = cu.l_org_id(+)
		AND gg.vc_currency_target = ''CNY''
		AND a.l_date = g.l_date
		AND a.l_date = gg.l_date
		AND g.l_set_no = nvl(b.l_set_no, f.l_set_no)
		AND gg.l_set_no = nvl(b.l_set_no, f.l_set_no)
		AND b.l_date = e.l_date(+)
		AND b.vc_inter_code = e.vc_inter_code(+)
		AND b.l_date = s.l_date(+)
		AND b.vc_inter_code = s.vc_inter_code(+)
		AND a.l_date = ww.l_date(+)
		AND (a.c_instruction_status IN (''1'' , ''4'')
			OR (a.c_instruction_status = ''3''
				AND (b.l_today_entrust_amount - b.l_today_deal_amount)<= 0 )
				OR (a.c_instruction_status = ''3''
					AND (b.l_today_entrust_amount - b.l_today_deal_amount)>0)
					OR (a.c_instruction_status = ''7'')
						OR a.c_instruction_status = ''5''
						OR a.c_instruction_status = ''6''
						OR a.c_instruction_status = ''2''
						OR a.c_instruction_status = ''9'' )
		AND (nvl(a.c_etf_auto, ''0'') IN (''0'', ''3'', ''4'', ''5'', ''6'', ''B'', ''C'', ''D'', ''E'')
			OR a.c_etf_auto = ''1''
			OR a.c_etf_auto = ''2''
			OR a.c_etf_auto = ''7''
			OR a.c_etf_auto = ''8''
			OR a.c_etf_auto = ''9''
			OR a.c_etf_auto = ''A'')
		AND a.l_date <= sf_get_tradedate(sf_init_date(),''-1'',''2'',''0'')
		AND a.l_date >= sf_get_tradedate(sf_init_date(),''-1'',''2'',''0'')
		AND c.vc_report_code = goldparam.contract_code_sge(+)
		AND c.l_date = goldparam.BUSINESS_DATE(+)
		AND a.l_group_id = t.l_group_id(+)
	GROUP BY
		a.l_date,
		a.l_daily_instruction_no,
		a.l_index_daily_modify,
		b.c_entrust_direction,
		b.c_position_flag ) tempa
WHERE
	rownum<150001
ORDER BY
	l_batch_serial_no DESC,
	l_daily_instruction_no DESC,
	l_index_daily_modify DESC,
	l_instruction_no DESC', 'DefaultInputProcessor', 'DefaultOutputProcessor', 'Y');

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-instruction');
INSERT INTO icc_compare_param
(SCENE_CODE, FIELD_SN, IS_SHOW_PARAM, FIELD_NAME, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD)
VALUES('A8-O32-instruction', 1, 'Y', '开始结束日期（,分割）', 'BEGIN_END_DATE', NULL, 'L_DATE');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-instruction');
INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 1, 'Y', '指令下达日期', 'INS_DATE', 'L_DATE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 2, 'Y', '指令序号', 'INS_SNO', 'L_DAILY_INSTRUCTION_NO', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 3, 'Y', '指令修改序号', 'INS_MOD_SNO', 'l_index_daily_modify', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 4, 'N', '回购天数', 'BB_DAYS', 'L_HG_DAYS', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 5, 'N', '买卖类别', 'BSFLAG', 'C_ENTRUST_DIRECTION', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 6, 'N', '清算速度', 'CLEAR_SPD', 'L_SETTLE_SPEED', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 7, 'N', '组合编号', 'COMB_ID', 'L_BASECOMBI_ID', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 8, 'N', '托管席位', 'CTDN_SEAT_NO', 'VC_SEAT_ID', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 9, 'N', '分发人', 'DISPATCH_OPER_ID', 'L_DISPENSE_OPERATOR', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 10, 'N', '到期清算金额', 'DUE_CLEARAMT', 'DQQSBALANCE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 11, 'N', '到期交割日', 'DUE_DELIV_DATE', 'L_SECOND_SETTLE_DATE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 12, 'N', '到期交割方式', 'DUE_DELIV_MTD', 'C_SECOND_SETTLE_TYPE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 13, 'N', '执行人', 'EXE_OPER', 'L_OPERATOR_NO', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 14, 'N', '首次交割日', 'FST_DELIV_DATE', 'L_FIRST_SETTLE_DATE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 15, 'N', '首次交割方式', 'FST_DELIV_MTD', 'C_FIRST_SETTLE_TYPE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 16, 'N', '指令金额', 'INS_AMT', 'EN_BALANCE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 17, 'N', '指令下达人', 'INS_OPER', 'L_DIRECT_OPERATOR', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 18, 'N', '指令价格', 'INS_PRICE', 'EN_PRICE1', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 19, 'N', '指令数量', 'INS_QTY', 'L_AMOUNT', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 20, 'N', '指令状态', 'INS_STATUS', 'C_INSTRUCTION_STATUS', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 21, 'N', '指令有效起始日期', 'INS_VALID_BEGINDATE', 'L_BEGIN_DATE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 22, 'N', '指令有效终止日期', 'INS_VALID_ENDDATE', 'L_END_DATE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 23, 'N', '成交完成状态', 'MATCH_FINISH_STATUS', 'C_DEAL_EXECUTE_STATUS', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 24, 'N', '交易市场', 'MKT_CODE', 'C_MARKET_NO', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 25, 'N', '委托完成状态', 'ORD_FINISH_STATUS', 'C_ENTRUST_EXECUTE_STATUS', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 26, 'N', '产品编号', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 27, 'N', '资产单元编号', 'PROJECT_ID', 'L_ASSET_ID', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 28, 'N', '交易对手ID', 'RIVAL_ID', 'L_TRADE_RIVAL_NO', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 29, 'N', '证券代码', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 30, 'N', '股东代码', 'SECUID', 'VC_STOCKHOLDER_ID', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 31, 'N', '当日成交金额', 'TD_MATCH_AMT', 'EN_TODAY_DEAL_BALANCE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 32, 'N', '当日成交数量', 'TD_MATCH_QTY', 'L_TODAY_DEAL_AMOUNT', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 33, 'N', '当日委托金额', 'TD_ORD_AMT', 'EN_TODAY_ENTRUST_BALANCE', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 34, 'N', '当日委托数量', 'TD_ORD_QTY', 'L_TODAY_ENTRUST_AMOUNT', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 35, 'N', '持仓方向', 'TRD_POSITION_DIRECT', 'C_POSITION_FLAG', NULL, NULL, NULL);

INSERT INTO icc_compare_output_field (SCENE_CODE, FIELD_SN, IS_PRIMARY_KEY, FIELD_NAME, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-instruction', 36, 'N', '投保标志', 'TRD_POSITION_TYPE', 'TRD_POSITION_TYPE', NULL, NULL, NULL);
