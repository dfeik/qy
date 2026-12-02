-- ============================================================
-- MySQL 版本（由 Oracle 版本自动转换）
-- 原文件: cmp_1_compare_scene_config_A8-O32-buyback.sql
-- 用途: 回购合约银行间拆借查询（仅配置 ICC核对.xlsx 第二页对应的 12 个字段）
-- 说明:
--   1. A8 源结果补充 BSFLAG、MATCHDATE、MATCHSNO、RIVAL_ID；
--   2. O32 源结果按 O32 查询 SQL 中“银行间拆借”逻辑聚合；
--   3. MATCHDATE、MATCHSNO 按主表行级标注作为主键字段。
-- ============================================================

DELETE FROM ICC_COMPARE_SCENE_CONFIG
WHERE SCENE_CODE IN ('A8-O32-buybackbankloan');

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
      'A8-O32-buybackbankloan',
      '回购合约银行间拆借查询',
      'A8',
      'BEX',
      NULL,
      '/api/queryIblendContract',
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'O32',
      'DB',
      'O32',
      CONCAT('SELECT
	rownum l_id,
	x.*
FROM
	(
	SELECT
		/*+ #HINT#30# */
		To_Char(a.l_Hg_Date) l_Hg_Date,
		--拆借日期
		a.l_Serial_No,
		a.l_Settle_Speed,
		To_Char(Nvl(a.l_Redeem_Lawdate, 0)) l_Redeem_Lawdate,
		--法定拆借到期日
		To_Char(Nvl(a.l_Redeem_Liquidate, 0)) l_Redeem_Liquidate,
		--实际拆借到期日
		a.l_Fund_Id,
		e.Vc_Combi_No,
		d.Vc_Fund_Name,
		h.l_Asset_Id,
		h.Vc_Asset_Name,
		Min(h.Vc_Asset_No) Vc_Asset_No,
		e.Vc_Combi_Name,
		c.Vc_Report_Code,
			(
				CASE
					WHEN a.C_ENTRUST_DIRECTION = ''O''
			OR a.C_ENTRUST_DIRECTION IN (''11'', ''12'', ''13'') THEN
						''00''
			WHEN a.C_ENTRUST_DIRECTION IN (''P'', ''p'')
			OR (a.C_ENTRUST_DIRECTION = ''C''
			AND a.C_MARKET_NO = ''6'') THEN
						''03''
			WHEN a.C_ENTRUST_DIRECTION IN (''Q'', ''q'') THEN
						''04''
			WHEN a.C_ENTRUST_DIRECTION = ''D''
			OR (a.C_ENTRUST_DIRECTION = ''r''
			AND a.C_MARKET_NO IN (''1'', ''2'')) THEN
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
			AND a.C_MARKET_NO = ''5'' THEN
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
			AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
						''1U''
			WHEN a.C_ENTRUST_DIRECTION = ''Y''
			AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
						''1V''
			WHEN a.C_ENTRUST_DIRECTION = ''X''
			AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
						''1W''
			WHEN a.C_ENTRUST_DIRECTION = ''W''
			AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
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
			AND a.C_MARKET_NO IN (''1'', ''2'') THEN
						''7A''
			WHEN a.C_ENTRUST_DIRECTION = ''Y''
			AND a.C_MARKET_NO IN (''1'', ''2'') THEN
						''7B''
			WHEN a.C_ENTRUST_DIRECTION = ''X''
			AND a.C_MARKET_NO IN (''1'', ''2'') THEN
						''7C''
			WHEN a.C_ENTRUST_DIRECTION = ''W''
			AND a.C_MARKET_NO IN (''1'', ''2'') THEN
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
			m.L_RIVAL_ID,
			a.C_MARKET_NO,
		(CASE
			WHEN b.c_entrust_direction = ''5'' THEN ''拆入''
			ELSE ''拆出''
		END) Vc_Entrustdir_Name,
		Sum(Decode(b.c_Fund_Direction, ''1'', -1, 1) * a.l_Deal_Amount) l_Deal_Amount,
		Decode(Sum(a.l_Deal_Amount),
                      0,
                      0,
                      Sum(a.En_Deal_Price * a.l_Deal_Amount) /
                      Sum(a.l_Deal_Amount)) En_Interest_Rate,
		--平均利率
		Sum(Decode(b.c_Fund_Direction, ''1'', 1, -1) *
                   a.En_Deal_Balance) en_zj,
		--拆入/拆出金额       
		Sum(Decode(b.c_Fund_Direction, ''1'', 1, -1) *
                   a.En_Deal_Balance - a.En_Fee) En_Net_Zj,
		--净拆入/拆出金额
		Sum(Decode(b.c_Fund_Direction, ''1'', -1, 1) *
                   (a.En_Deal_Balance + a.En_Redeem_Interest)) En_Ret_Zj,
		--返回金额
		Sum(Decode(b.c_Fund_Direction, ''1'', -1, 1) *
                   a.En_Redeem_Interest - a.En_Fee) En_Profit,
		--利润
		a.l_Operator_No,
		a.Vc_Inter_Code,
		c.c_Stock_Type,
		a.c_Redeal_Flag,
		c.c_Asset_Class,
		e.l_Combi_Id l_Basecombi_Id,
		Max(m.Vc_Name) Vc_Rival_Name,
		Max(d.vc_fund_managers)vc_fund_managers
	FROM
		Thgregister a,
		Tentrustdirection b,
		Tstockinfo c,
		Tfundinfo d,
		Tcombi e,
		Tasset h,
		(
		SELECT
			l_Date,
			l_Entrust_Serial_No,
			l_Trade_Rival_No
		FROM
			Tbankrealdeal
	UNION ALL
		SELECT
			l_Date,
			l_Entrust_Serial_No,
			l_Trade_Rival_No
		FROM
			Thisbankrealdeal
               ) k,
		Ttraderival m
	WHERE
		a.c_Entrust_Direction = b.c_Entrust_Direction
		AND a.c_Market_No = b.c_Market_No
		AND a.Vc_Inter_Code = c.Vc_Inter_Code
		AND a.l_Fund_Id = d.l_Fund_Id
		AND a.l_Basecombi_Id = e.l_Combi_Id
		AND e.l_Asset_Id = h.l_Asset_Id
		AND a.l_Hg_Date = k.l_Date(+)
		AND a.l_Entrust_Serial_No = k.l_Entrust_Serial_No(+)
		AND k.l_Trade_Rival_No = m.l_Rival_Id(+)
		AND a.c_Market_No = ''5''
		AND c.c_Stock_Type IN (''z'')
		AND c.c_asset_class = ''5''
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
		AND (a.c_redeal_flag = ''0''
			OR (a.c_redeal_flag = ''1''
				AND a.L_REDEEM_LIQUIDATE = 20261022))
	GROUP BY
		a.l_Hg_Date,
		a.l_Serial_No,
		a.l_Settle_Speed,
		a.l_Redeem_Lawdate,
		a.l_Redeem_Liquidate,
		a.l_Fund_Id,
		e.Vc_Combi_No,
		d.Vc_Fund_Name,
		e.Vc_Combi_Name,
		c.Vc_Report_Code,
		b.c_entrust_direction,
		a.l_Operator_No,
		a.Vc_Inter_Code,
		c.c_Stock_Type,
		a.c_Redeal_Flag,
		c.c_Asset_Class,
		e.l_Combi_Id,
		h.l_Asset_Id,
		h.Vc_Asset_Name,
		a.C_ENTRUST_DIRECTION,
		m.L_RIVAL_ID,
		a.C_MARKET_NO
UNION ALL
	SELECT
		/*+ #HINT#30# */
		To_Char(a.l_Hg_Date) l_Hg_Date,
		--拆借日期
		a.l_Serial_No,
		a.l_Settle_Speed,
		To_Char(Nvl(a.l_Redeem_Lawdate, 0)) l_Redeem_Lawdate,
		--法定拆借到期日
		To_Char(Nvl(a.l_Redeem_Liquidate, 0)) l_Redeem_Liquidate,
		--实际拆借到期日
		a.l_Fund_Id,
		e.Vc_Combi_No,
		d.Vc_Fund_Name,
		h.l_Asset_Id,
		h.Vc_Asset_Name,
		Min(h.Vc_Asset_No) Vc_Asset_No,
		e.Vc_Combi_Name,
		c.Vc_Report_Code,
		(
			CASE
				WHEN a.C_ENTRUST_DIRECTION = ''O''
			OR a.C_ENTRUST_DIRECTION IN (''11'', ''12'', ''13'') THEN
					''00''
			WHEN a.C_ENTRUST_DIRECTION IN (''P'', ''p'')
				OR (a.C_ENTRUST_DIRECTION = ''C''
					AND a.C_MARKET_NO = ''6'') THEN
					''03''
				WHEN a.C_ENTRUST_DIRECTION IN (''Q'', ''q'') THEN
					''04''
				WHEN a.C_ENTRUST_DIRECTION = ''D''
					OR (a.C_ENTRUST_DIRECTION = ''r''
						AND a.C_MARKET_NO IN (''1'', ''2'')) THEN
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
						AND a.C_MARKET_NO = ''5'' THEN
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
							AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
					''1U''
							WHEN a.C_ENTRUST_DIRECTION = ''Y''
								AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
					''1V''
								WHEN a.C_ENTRUST_DIRECTION = ''X''
									AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
					''1W''
									WHEN a.C_ENTRUST_DIRECTION = ''W''
										AND a.C_MARKET_NO IN (''7'', ''4'', ''9'', ''3'', ''k'', ''i'') THEN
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
											AND a.C_MARKET_NO IN (''1'', ''2'') THEN
					''7A''
											WHEN a.C_ENTRUST_DIRECTION = ''Y''
												AND a.C_MARKET_NO IN (''1'', ''2'') THEN
					''7B''
												WHEN a.C_ENTRUST_DIRECTION = ''X''
													AND a.C_MARKET_NO IN (''1'', ''2'') THEN
					''7C''
													WHEN a.C_ENTRUST_DIRECTION = ''W''
														AND a.C_MARKET_NO IN (''1'', ''2'') THEN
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
		m.L_RIVAL_ID,
		a.C_MARKET_NO,
		(CASE
			WHEN b.c_entrust_direction = ''5'' THEN ''拆入''
			ELSE ''拆出''
		END) Vc_Entrustdir_Name,
		Sum(Decode(b.c_Fund_Direction, ''1'', -1, 1) * a.l_Deal_Amount) l_Deal_Amount,
		Decode(Sum(a.l_Deal_Amount),
                      0,
                      0,
                      Sum(a.En_Deal_Price * a.l_Deal_Amount) /
                      Sum(a.l_Deal_Amount)) En_Interest_Rate,
		--平均利率
		Sum(Decode(b.c_Fund_Direction, ''1'', 1, -1) *
                   a.En_Deal_Balance) en_zj,
		--拆入/拆出金额       
		Sum(Decode(b.c_Fund_Direction, ''1'', 1, -1) *
                   a.En_Deal_Balance - a.En_Fee) En_Net_Zj,
		--净拆入/拆出金额
		Sum(Decode(b.c_Fund_Direction, ''1'', -1, 1) *
                   (a.En_Deal_Balance + a.En_Redeem_Interest)) En_Ret_Zj,
		--返回金额
		Sum(Decode(b.c_Fund_Direction, ''1'', -1, 1) *
                   a.En_Redeem_Interest - a.En_Fee) En_Profit,
		--利润
		a.l_Operator_No,
		a.Vc_Inter_Code,
		c.c_Stock_Type,
		a.c_Redeal_Flag,
		c.c_Asset_Class,
		e.l_Combi_Id l_Basecombi_Id,
		Max(m.Vc_Name) Vc_Rival_Name,
		Max(d.vc_fund_managers)vc_fund_managers
	FROM
		thishgregister a,
		Tentrustdirection b,
		thisstockinfo c,
		Tfundinfo d,
		Tcombi e,
		Tasset h,
		Thisbankrealdeal k,
		Ttraderival m
	WHERE
		a.c_Entrust_Direction = b.c_Entrust_Direction
		AND a.c_Market_No = b.c_Market_No
		AND a.Vc_Inter_Code = c.Vc_Inter_Code
		AND a.l_hg_date = c.l_date
		AND a.l_Fund_Id = d.l_Fund_Id
		AND a.l_Basecombi_Id = e.l_Combi_Id
		AND e.l_Asset_Id = h.l_Asset_Id
		AND a.l_Hg_Date = k.l_Date(+)
		AND a.l_Entrust_Serial_No = k.l_Entrust_Serial_No(+)
		AND k.l_Trade_Rival_No = m.l_Rival_Id(+)
		AND a.c_Market_No = ''5''
		AND c.c_Stock_Type IN (''z'')
		AND c.c_asset_class = ''5''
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
		a.l_Hg_Date,
		a.l_Serial_No,
		a.l_Settle_Speed,
		a.l_Redeem_Lawdate,
		a.l_Redeem_Liquidate,
		a.l_Fund_Id,
		e.Vc_Combi_No,
		d.Vc_Fund_Name,
		e.Vc_Combi_Name,
		c.Vc_Report_Code,
		b.c_entrust_direction,
		a.l_Operator_No,
		a.Vc_Inter_Code,
		c.c_Stock_Type,
		a.c_Redeal_Flag,
		c.c_Asset_Class,
		e.l_Combi_Id,
		h.l_Asset_Id,
		h.Vc_Asset_Name,
		a.C_ENTRUST_DIRECTION,
		m.L_RIVAL_ID,
		a.C_MARKET_NO
) x
WHERE
	rownum <= 150000
'),
      'DefaultInputProcessor',
      'DefaultOutputProcessor',
      'Y'
  );

DELETE FROM ICC_COMPARE_PARAM WHERE SCENE_CODE IN ('A8-O32-buybackbankloan');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-buybackbankloan', 1, '业务日期', 'Y', 'BUSIDATE', NULL, 'L_DATE');
INSERT INTO ICC_COMPARE_PARAM (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_SHOW_PARAM, SOURCE_FIELD, CONVERTER_CLASS, TARGET_FIELD) VALUES ('A8-O32-buybackbankloan', 2, '产品编号', 'Y', 'PRODUCT_ID', NULL, 'L_FUND_ID');

DELETE FROM ICC_COMPARE_OUTPUT_FIELD WHERE SCENE_CODE IN ('A8-O32-buybackbankloan');
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 1, '返回金额', 'N', 'BB_DUE_CLEARAMT', 'EN_RET_ZJ', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 2, '拆借方向', 'N', 'BSFLAG', 'C_ENTRUST_DIRECTION', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 3, '清算速度', 'N', 'CLEAR_SPD', 'L_SETTLE_SPEED', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 4, '组合编号', 'N', 'COMB_ID', 'VC_COMBI_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 5, '拆借金额', 'N', 'CONTRACT_BB_AMT', 'EN_ZJ', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 6, '实际拆借到期日', 'N', 'DUE_TRD_DATE', 'L_REDEEM_LIQUIDATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 7, '拆借日期', 'Y', 'MATCHDATE', 'L_HG_DATE', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 8, '流水号', 'Y', 'MATCHSNO', 'L_SERIAL_NO', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 9, '平均利率(%)', 'N', 'MATCH_PRICE', 'EN_INTEREST_RATE', '4', NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 10, '基金编号', 'N', 'PRODUCT_ID', 'L_FUND_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 11, '交易对手', 'N', 'RIVAL_ID', 'L_RIVAL_ID', NULL, NULL, NULL);
INSERT INTO ICC_COMPARE_OUTPUT_FIELD (SCENE_CODE, FIELD_SN, FIELD_NAME, IS_PRIMARY_KEY, SOURCE_FIELD, TARGET_FIELD, COMPARE_SCALE, SOURCE_VAL_CONF, TARGET_VAL_CONF) VALUES ('A8-O32-buybackbankloan', 12, '拆借代码', 'N', 'SCR_CODE', 'VC_REPORT_CODE', NULL, NULL, NULL);
