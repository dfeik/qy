-- ICC 数据迁移核对工具：初始化表脚本
-- 说明：仅包含核对配置表与结果表的建表 DDL，可重复执行。

-- 删除核对场景主表
CALL ddl_drop_table('ICC_COMPARE_SCENE_CONFIG');

-- 注册核对场景
CALL ddl_register_table(
      'ICC_COMPARE_SCENE_CONFIG', -- 目标表名
      'ICC核对场景主表', -- 表注释
      'SCENE_CODE', -- 主键字段列表
      'PK_ICC_COMPARE_SCENE_CONFIG', -- 主键名
      'N', -- 是否分区
      NULL, -- 分区类型
      NULL, -- 分区键
      NULL, -- 初始分区名
      NULL -- 初始分区值
);
-- 注册核对场景主表字段：场景编码
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SCENE_CODE', 'VARCHAR2(64)', 'NOT NULL', NULL, NULL, '场景编码');
-- 注册核对场景主表字段：场景名称
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SCENE_NAME', 'VARCHAR2(128)', 'NULL', NULL, NULL, '场景名称');
-- 注册核对场景主表字段：来源系统
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SOURCE_SYSTEM', 'VARCHAR2(64)', 'NULL', NULL, NULL, '来源系统');
-- 注册核对场景主表字段：来源类型
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SOURCE_TYPE', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源类型：LBM/BEX/DB');
-- 注册核对场景主表字段：来源数据源
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SOURCE_DATASOURCE', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源数据源，DB类型必填，LBM/BEX不填');
-- 注册核对场景主表字段：来源结果来源
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SOURCE_RESULT_SOURCE', 'CLOB', 'NULL', NULL, NULL, '来源结果来源，LBM填功能号，BEX填接口，DB填SQL');
-- 注册核对场景主表字段：来源入参处理器
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SOURCE_INPUT_PARAM_PROCESSOR', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源入参处理器');
-- 注册核对场景主表字段：来源出参处理器
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'SOURCE_OUTPUT_RESULT_PROCESSOR', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源出参处理器');
-- 注册核对场景主表字段：目标系统
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'TARGET_SYSTEM', 'VARCHAR2(64)', 'NULL', NULL, NULL, '目标系统');
-- 注册核对场景主表字段：目标类型
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'TARGET_TYPE', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标类型：LBM/BEX/DB');
-- 注册核对场景主表字段：目标数据源
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'TARGET_DATASOURCE', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标数据源，DB类型必填，LBM/BEX不填');
-- 注册核对场景主表字段：目标结果来源
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'TARGET_RESULT_SOURCE', 'CLOB', 'NULL', NULL, NULL, '目标结果来源，LBM填功能号，BEX填接口，DB填SQL');
-- 注册核对场景主表字段：目标入参处理器
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'TARGET_INPUT_PARAM_PROCESSOR', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标入参处理器');
-- 注册核对场景主表字段：目标出参处理器
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'TARGET_OUTPUT_RESULT_PROCESSOR', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标出参处理器');
-- 注册核对场景主表字段：启用标志
CALL ddl_register_table_column('ICC_COMPARE_SCENE_CONFIG', 'ENABLED_FLAG', 'CHAR(1)', 'NULL', NULL, NULL, '启用标志');

-- 创建核对场景主表
CALL ddl_create_table('ICC_COMPARE_SCENE_CONFIG');

-- 删除主键入参配置表
CALL ddl_drop_table('ICC_COMPARE_PARAM');

-- 注册主键入参配置表
CALL ddl_register_table(
      'ICC_COMPARE_PARAM', -- 目标表名
      'ICC核对主键入参配置表', -- 表注释
      'SCENE_CODE,FIELD_SN', -- 主键字段列表
      'PK_ICC_COMPARE_PARAM', -- 主键名
      'N', -- 是否分区
      NULL, -- 分区类型
      NULL, -- 分区键
      NULL, -- 初始分区名
      NULL -- 初始分区值
);
-- 注册主键入参配置表字段：场景编码
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'SCENE_CODE', 'VARCHAR2(64)', 'NOT NULL', NULL, NULL, '场景编码');
-- 注册主键入参配置表字段：字段序号
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'FIELD_SN', 'NUMBER(10)', 'NOT NULL', NULL, NULL, '字段序号');
-- 注册入参配置表字段：是否页面展示查询条件
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'IS_SHOW_PARAM', 'CHAR(1)', 'NULL', NULL, NULL, '是否页面展示查询条件');
-- 注册主键入参配置表字段：字段名称
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'FIELD_NAME', 'VARCHAR2(128)', 'NULL', NULL, NULL, '字段名称');
-- 注册主键入参配置表字段：来源字段名
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'SOURCE_FIELD', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源字段名，对应A8字段');
-- 注册主键入参配置表字段：转换类名
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'CONVERTER_CLASS', 'VARCHAR2(256)', 'NULL', NULL, NULL, '来源/目标字段值转换类名');
-- 注册主键入参配置表字段：目标字段名
CALL ddl_register_table_column('ICC_COMPARE_PARAM', 'TARGET_FIELD', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标字段名');

-- 创建主键入参配置表
CALL ddl_create_table('ICC_COMPARE_PARAM');

-- 删除出参核对字段配置表
CALL ddl_drop_table('ICC_COMPARE_OUTPUT_FIELD');

-- 注册出参核对字段配置表
CALL ddl_register_table(
      'ICC_COMPARE_OUTPUT_FIELD', -- 目标表名
      'ICC核对出参字段配置表', -- 表注释
      'SCENE_CODE,FIELD_SN', -- 主键字段列表
      'PK_ICC_COMPARE_OUTPUT_FIELD', -- 主键名
      'N', -- 是否分区
      NULL, -- 分区类型
      NULL, -- 分区键
      NULL, -- 初始分区名
      NULL -- 初始分区值
);
-- 注册出参核对字段配置表字段：场景编码
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'SCENE_CODE', 'VARCHAR2(64)', 'NOT NULL', NULL, NULL, '场景编码');
-- 注册出参核对字段配置表字段：字段序号
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'FIELD_SN', 'NUMBER(10)', 'NOT NULL', NULL, NULL, '字段序号');
-- 注册出参核对字段配置表字段：是否主键
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'IS_PRIMARY_KEY', 'CHAR(1)', 'NULL', NULL, NULL, '是否主键');
-- 注册出参核对字段配置表字段：字段名称
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'FIELD_NAME', 'VARCHAR2(128)', 'NULL', NULL, NULL, '字段名称');
-- 注册出参核对字段配置表字段：来源出参字段
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'SOURCE_FIELD', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源出参字段，对应A8字段');
-- 注册出参核对字段配置表字段：目标出参字段
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'TARGET_FIELD', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标出参字段');
-- 注册出参核对字段配置表字段：对比精度
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'COMPARE_SCALE', 'VARCHAR2(16)', 'NULL', NULL, NULL, '对比精度');
-- 注册出参核对字段配置表字段：来源取值表达式
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'SOURCE_VAL_CONF', 'CLOB', 'NULL', NULL, NULL, '来源取值表达式');
-- 注册出参核对字段配置表字段：目标取值表达式
CALL ddl_register_table_column('ICC_COMPARE_OUTPUT_FIELD', 'TARGET_VAL_CONF', 'CLOB', 'NULL', NULL, NULL, '目标取值表达式');

-- 创建出参核对字段配置表
CALL ddl_create_table('ICC_COMPARE_OUTPUT_FIELD');

-- 删除统一核对结果表
CALL ddl_drop_table('ICC_COMPARE_RESULT');

-- 注册统一核对结果表
CALL ddl_register_table(
      'ICC_COMPARE_RESULT', -- 目标表名
      'ICC统一核对结果表', -- 表注释
      'RESULT_ID', -- 主键字段列表
      'PK_ICC_COMPARE_RESULT', -- 主键名
      'N', -- 是否分区
      NULL, -- 分区类型
      NULL, -- 分区键
      NULL, -- 初始分区名
      NULL -- 初始分区值
);
-- 注册统一核对结果表字段：结果序号
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'RESULT_ID', 'NUMBER(20)', 'NOT NULL', NULL, NULL, '结果序号');
-- 注册统一核对结果表字段：场景编码
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'SCENE_CODE', 'VARCHAR2(64)', 'NULL', NULL, NULL, '场景编码');
-- 注册统一核对结果表字段：主键拼接列
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'COMPARE_KEY', 'VARCHAR2(2000)', 'NULL', NULL, NULL, '主键拼接列');
-- 注册统一核对结果表字段：场景名
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'SCENE_NAME', 'VARCHAR2(128)', 'NULL', NULL, NULL, '场景名');
-- 注册统一核对结果表字段：字段名称
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'FIELD_NAME', 'VARCHAR2(128)', 'NULL', NULL, NULL, '字段名称');
-- 注册统一核对结果表字段：来源字段
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'SOURCE_FIELD', 'VARCHAR2(128)', 'NULL', NULL, NULL, '来源字段');
-- 注册统一核对结果表字段：来源值
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'SOURCE_VALUE', 'VARCHAR2(4000)', 'NULL', NULL, NULL, '来源值');
-- 注册统一核对结果表字段：目标字段
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'TARGET_FIELD', 'VARCHAR2(128)', 'NULL', NULL, NULL, '目标字段');
-- 注册统一核对结果表字段：目标值
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'TARGET_VALUE', 'VARCHAR2(4000)', 'NULL', NULL, NULL, '目标值');
-- 注册统一核对结果表字段：核对结果
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'RESULT', 'VARCHAR2(32)', 'NULL', NULL, NULL, '核对结果');
-- 注册统一核对结果表字段：差值
CALL ddl_register_table_column('ICC_COMPARE_RESULT', 'DIFF_VALUE', 'VARCHAR2(128)', 'NULL', NULL, NULL, '差值');

-- 创建统一核对结果表
CALL ddl_create_table('ICC_COMPARE_RESULT');


COMMIT;
