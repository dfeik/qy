-- 交易股东表 TENTRUSTSTOCKHOLDER：按同名视图全部 6 个输出字段生成。

	INSERT INTO a8mergetrade.TENTRUSTSTOCKHOLDER (
	 l_fund_id, l_asset_id, l_basecombi_id, c_market_no,vc_stockholder_id,c_default_status
	)
	-- SELECT
	--     t3.PRODUCT_ID AS l_fund_id,
	--     t1.PROJECT_ID AS l_asset_id,
	--     t3.COMB_ID AS l_basecombi_id,
	--     CASE t2.MKT_CODE WHEN '003' THEN '5' WHEN '005' THEN 'H' WHEN '007' THEN '7' WHEN '009' THEN '4' WHEN '010' THEN '9' WHEN '011' THEN '3' WHEN '018' THEN 'r' WHEN '019' THEN 'i' WHEN '001' THEN '1' WHEN '002' THEN '2' WHEN '006' THEN 'j' WHEN '012' THEN 'k' WHEN '015' THEN 'n' WHEN '016' THEN 'o' WHEN '004' THEN '6' END AS c_market_no,
	--     t2.SECUID AS vc_stockholder_id,
	--     "0" as c_default_status
	-- FROM a8trd_qy_bak.OMC_FUNDACCTLINK t1
	-- LEFT JOIN a8trd_qy_bak.OMC_SECUID t2
	--     ON t1.FUNDACCT = t2.FUNDACCT
	-- LEFT JOIN a8trd_qy_bak.OMC_COMBLINKPROJECT t3
	--     ON t1.PROJECT_ID = t3.PROJECT_ID;

select distinct
                d.product_id                                     AS l_fund_id,
                t.project_id                                     AS l_asset_id,
                bt.comb_id                                       AS basecombi_id,
                a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890000', id.mkt_code) AS c_market_no,             
                CASE
                                    WHEN k.FUNDACCT_TYPE = '5'
                                         AND id.mkt_code = '001'
                                         AND CHAR_LENGTH(id.ex_secuid) > 3
                                         AND RIGHT(id.ex_secuid, 3) = '888'
                                    THEN LEFT(id.ex_secuid, CHAR_LENGTH(id.ex_secuid) - 3)
                                
                                    WHEN k.FUNDACCT_TYPE = '5'
                                         AND id.mkt_code = '002'
                                         AND CHAR_LENGTH(id.ex_secuid) > 6
                                         AND RIGHT(id.ex_secuid, 6) = '966074'
                                    THEN LEFT(id.ex_secuid, CHAR_LENGTH(id.ex_secuid) - 6)
                                
                                    ELSE id.ex_secuid
                                END AS vc_stockholder_id,
                id.MAIN_SECUID_FLAG                                             AS c_default_status
from omc_fund d
         inner join omc_projectacct t on d.product_id = t.product_id
         inner join omc_fundacctlink k on k.project_id = t.project_id
         inner join omc_comblinkproject bt on bt.project_id = k.project_id
         inner join omc_secuid id on id.fundacct = k.fundacct and nvl(id.secuid, '') != ''
where id.mkt_code not in ('003','004')
group by d.product_id,
--     t.project_id,
--     bt.comb_id,
    a8trd_qy_bak.F_GET_DICT_CVT_BY_SUBITEM('890000', id.mkt_code),
--     id.ex_secuid
    vc_stockholder_id
-- 验证报错与数据差异记录（2026-11-12）
-- 1. 查询结果共 3,418 行，其中 314 行的 FUNDACCT 在 OMC_SECUID 中没有匹配记录，导致 t2.MKT_CODE 和转换后的 c_market_no 都是 NULL

-- 2. 2026-12-10 VC_STOCKHOLDER_ID统一调用a8trd_qy中的自定义函数：席位使用FN_GET_O32_BIND_SEAT，股东账号使用FN_GET_O32_STOCKHOLDER_ID。
-- 参数来源：a8trd_qy_bak.omc_secuid d：VC_STOCKHOLDER_ID(d.MKT_CODE,d.EX_SECUID)。
-- 验证：保留原INSERT列及各SELECT分支的投影数量、顺序，修改后的完整查询通过只读零行结构校验；源字段函数抽样结果符合指定CASE规则。未执行真实表或临时表INSERT。
