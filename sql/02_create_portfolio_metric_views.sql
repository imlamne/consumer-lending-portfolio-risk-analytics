CREATE VIEW risk.application_metrics AS
WITH counts AS (
    SELECT COUNT_BIG(*) AS total,
        COUNT_BIG(CASE WHEN NAME_CONTRACT_STATUS = 'Approved' THEN 1 END) AS approved,
        COUNT_BIG(CASE WHEN NAME_CONTRACT_STATUS = 'Refused' THEN 1 END) AS refused,
        COUNT_BIG(CASE WHEN NAME_CONTRACT_STATUS = 'Canceled' THEN 1 END) AS canceled,
        COUNT_BIG(CASE WHEN NAME_CONTRACT_STATUS = 'Unused offer' THEN 1 END) AS unused
    FROM risk.Application
)
SELECT metric_id, numerator, denominator,
    CASE WHEN metric_id = 'M01' THEN numerator
         ELSE CAST(numerator AS decimal(28,12)) / NULLIF(denominator,0) END AS metric_value
FROM counts CROSS APPLY (VALUES
    ('M01', total, CAST(NULL AS bigint)), ('M02', approved, approved+refused),
    ('M03', refused, approved+refused), ('M04', approved, total),
    ('M05', canceled, total), ('M06', unused, total)
) v(metric_id,numerator,denominator);
GO
CREATE VIEW risk.linked_snapshot AS
SELECT p.SK_ID_PREV, p.SK_ID_CURR, p.MONTHS_BALANCE, p.NAME_CONTRACT_STATUS,
    p.SK_DPD, CASE WHEN p.SK_DPD = 0 THEN 0 WHEN p.SK_DPD < 10 THEN 1
        WHEN p.SK_DPD < 30 THEN 2 WHEN p.SK_DPD < 60 THEN 3
        WHEN p.SK_DPD < 90 THEN 4 ELSE 5 END AS bucket_id
FROM risk.POS p JOIN risk.Application a
    ON p.SK_ID_PREV = a.SK_ID_PREV AND p.SK_ID_CURR = a.SK_ID_CURR
WHERE a.NAME_CONTRACT_STATUS = 'Approved'
    AND a.NAME_CONTRACT_TYPE IN ('Consumer loans','Cash loans')
    AND p.MONTHS_BALANCE <= -1 AND p.SK_DPD >= 0;
GO
CREATE VIEW risk.active_dpd_metrics AS
WITH counts AS (
    SELECT bucket_id, COUNT_BIG(*) AS n
    FROM risk.linked_snapshot WHERE NAME_CONTRACT_STATUS = 'Active'
    GROUP BY bucket_id
), definitions AS (
    SELECT * FROM (VALUES ('M09',2,5),('M10',3,5),('M11',4,5),('M12',5,5),
        ('M13',0,0),('M13',1,1),('M13',2,2),('M13',3,3),('M13',4,4),('M13',5,5)
    ) v(metric_id,low_bucket,high_bucket)
), totals AS (
    SELECT d.metric_id,d.low_bucket,d.high_bucket,
        SUM(CASE WHEN c.bucket_id BETWEEN d.low_bucket AND d.high_bucket THEN c.n ELSE 0 END) AS numerator,
        COALESCE(SUM(c.n),0) AS denominator
    FROM definitions d LEFT JOIN counts c ON 1=1
    GROUP BY d.metric_id,d.low_bucket,d.high_bucket
)
SELECT *, CAST(numerator AS decimal(28,12))/NULLIF(denominator,0) AS metric_value FROM totals;
GO
CREATE VIEW risk.migration_metrics AS
WITH counts AS (
    SELECT o.bucket_id AS origin, CASE WHEN d.NAME_CONTRACT_STATUS='Completed' THEN 6 ELSE d.bucket_id END AS destination,
        COUNT_BIG(*) AS n
    FROM risk.linked_snapshot o JOIN risk.linked_snapshot d
        ON d.SK_ID_PREV=o.SK_ID_PREV AND d.MONTHS_BALANCE=o.MONTHS_BALANCE+1
    WHERE o.NAME_CONTRACT_STATUS='Active' AND d.NAME_CONTRACT_STATUS IN ('Active','Completed')
    GROUP BY o.bucket_id, CASE WHEN d.NAME_CONTRACT_STATUS='Completed' THEN 6 ELSE d.bucket_id END
), cells AS (
    SELECT o.id AS origin,d.id AS destination,COALESCE(c.n,0) AS numerator
    FROM (VALUES (0),(1),(2),(3),(4),(5)) o(id)
    CROSS JOIN (VALUES (0),(1),(2),(3),(4),(5),(6)) d(id)
    LEFT JOIN counts c ON c.origin=o.id AND c.destination=d.id
), totals AS (
    SELECT *, SUM(numerator) OVER (PARTITION BY origin) AS denominator FROM cells
)
SELECT 'M16' AS metric_id,origin,destination,numerator,denominator,
    CAST(numerator AS decimal(28,12))/NULLIF(denominator,0) AS metric_value FROM totals;

