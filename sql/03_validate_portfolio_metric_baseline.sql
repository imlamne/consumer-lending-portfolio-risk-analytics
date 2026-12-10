-- Expected values from the approved independent portfolio baseline.
-- BR04 codes 0..5 denote 0, 1-9, 10-29, 30-59, 60-89, 90+ days. Destination 6 denotes Completed.
SET NOCOUNT ON;
IF (SELECT COUNT_BIG(*) FROM risk.Application) <> 1670214
    OR (SELECT COUNT_BIG(*) FROM risk.POS) <> 10001358
    OR (SELECT COUNT_BIG(*) FROM risk.linked_snapshot) <> 9660797
    THROW 51003, 'Source or linked loan-month population differs from the approved baseline.', 1;

DECLARE @expected TABLE (metric_id char(3), origin int, destination int, numerator bigint, denominator bigint);
INSERT INTO @expected VALUES
    ('M01',-1,-1,1670214,NULL),('M02',-1,-1,1036781,1327459),('M03',-1,-1,290678,1327459),
    ('M04',-1,-1,1036781,1670214),('M05',-1,-1,316319,1670214),('M06',-1,-1,26436,1670214),
    ('M09',2,5,114929,8870124),('M10',3,5,65716,8870124),('M11',4,5,58707,8870124),
    ('M12',5,5,54621,8870124),('M13',0,0,8651172,8870124),('M13',1,1,104023,8870124),
    ('M13',2,2,49213,8870124),('M13',3,3,7009,8870124),('M13',4,4,4086,8870124),('M13',5,5,54621,8870124);
INSERT INTO @expected
SELECT 'M16',origin,destination,n,denominator
FROM (VALUES
    (0,7683241,62190,29615,604,2,193,646941,8422786),
    (1,49718,39958,1491,2764,0,0,7483,101414),
    (2,19459,381,17893,3324,79,0,6056,47192),
    (3,1012,485,153,301,3979,71,754,6755),
    (4,148,6,8,14,25,3574,215,3990),
    (5,1521,2,1,0,1,50775,1643,53943)
) matrix(origin,b0,b1,b2,b3,b4,b5,completed,denominator)
CROSS APPLY (VALUES (0,b0),(1,b1),(2,b2),(3,b3),(4,b4),(5,b5),(6,completed)) v(destination,n);
SELECT metric_id, -1 AS origin, -1 AS destination, numerator, denominator, metric_value
INTO #actual FROM risk.application_metrics
UNION ALL SELECT metric_id,low_bucket,high_bucket,numerator,denominator,metric_value FROM risk.active_dpd_metrics
UNION ALL SELECT metric_id,origin,destination,numerator,denominator,metric_value FROM risk.migration_metrics;
IF (SELECT COUNT(*) FROM #actual) <> 58 OR EXISTS (
    SELECT * FROM @expected EXCEPT SELECT metric_id,origin,destination,numerator,denominator FROM #actual
) OR EXISTS (
    SELECT 1 FROM #actual WHERE metric_value IS NULL OR ABS(metric_value -
        CASE WHEN metric_id='M01' THEN numerator ELSE CAST(numerator AS decimal(28,12))/NULLIF(denominator,0) END) > 0.000000001
)
    THROW 51004, 'One or more of the 58 metric cells failed approved portfolio baseline parity.', 1;
SELECT metric_id,origin,destination,numerator,denominator,metric_value FROM #actual ORDER BY metric_id,origin,destination;


