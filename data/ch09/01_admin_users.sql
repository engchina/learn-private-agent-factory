-- 第9章 Step 1：ADMIN で実行する
-- パスワードは画面に表示されない。ADB の規則：12〜30 文字、英大文字・英小文字・数字を各1文字以上、ユーザー名と " を含めない
SET VERIFY OFF
ACCEPT aoba_pw    CHAR PROMPT 'AOBA のパスワード: '    HIDE
ACCEPT aoba_ro_pw CHAR PROMPT 'AOBA_RO のパスワード: ' HIDE

CREATE USER AOBA IDENTIFIED BY "&aoba_pw";
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO AOBA;
ALTER USER AOBA QUOTA UNLIMITED ON DATA;

CREATE USER AOBA_RO IDENTIFIED BY "&aoba_ro_pw";
GRANT CREATE SESSION TO AOBA_RO;

UNDEFINE aoba_pw
UNDEFINE aoba_ro_pw

-- AOBA で Database Actions にサインインできるようにする
BEGIN
  ORDS_ADMIN.ENABLE_SCHEMA(
    p_enabled             => TRUE,
    p_schema              => 'AOBA',
    p_url_mapping_type    => 'BASE_PATH',
    p_url_mapping_pattern => 'aoba',
    p_auto_rest_auth      => TRUE);
END;
/

SELECT username, account_status
  FROM dba_users
 WHERE username IN ('AOBA', 'AOBA_RO')
 ORDER BY username;
