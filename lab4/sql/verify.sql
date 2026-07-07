-- verify.sql
-- 实验4：对比 model 与 model_recover 的数据一致性
-- 使用实验 3 复杂查询五（集合运算）作为验证查询

-- 查看两库 SC 表记录数
SELECT 'model' AS db_name, COUNT(*) AS sc_count FROM model.SC
UNION ALL
SELECT 'model_recover', COUNT(*) FROM model_recover.SC;

-- 在 model 中执行
USE model;
SELECT C.Cno, C.Cname, C.Ccredit
FROM SC
JOIN S ON SC.Sno = S.Sno
JOIN C ON SC.Cno = C.Cno
WHERE S.Sname = '马莉'
  AND C.Cno NOT IN (
      SELECT SC2.Cno
      FROM SC SC2
      JOIN S s2 ON SC2.Sno = s2.Sno
      WHERE s2.Sname = '张帆'
  );

-- 在 model_recover 中执行相同查询
USE model_recover;
SELECT C.Cno, C.Cname, C.Ccredit
FROM SC
JOIN S ON SC.Sno = S.Sno
JOIN C ON SC.Cno = C.Cno
WHERE S.Sname = '马莉'
  AND C.Cno NOT IN (
      SELECT SC2.Cno
      FROM SC SC2
      JOIN S s2 ON SC2.Sno = s2.Sno
      WHERE s2.Sname = '张帆'
  );
