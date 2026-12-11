-- Run as: USER1
SELECT view_name FROM USER_VIEWS
WHERE view_name IN ('V_CLAIMS_DETAILS','V_CLAIMS_SUMMARY');

-- Run as: USER1
SELECT object_name, object_type, status FROM USER_OBJECTS
WHERE object_name IN ('V_CLAIMS_DETAILS','V_CLAIMS_SUMMARY');

-- Run as: USER1
SELECT * FROM V_Claims_DETAILS ORDER BY ClaimID;

-- Run as: USER1
SELECT * FROM V_Claims_SUMMARY ORDER BY Category;

-- Run as: USER1
SELECT (SELECT SUM(TotalAmount) FROM V_Claims_SUMMARY) AS summary_total,
       (SELECT SUM(Amount)      FROM V_Claims_DETAILS) AS details_total
FROM DUAL;

-- Run as: USER2
SELECT * FROM USER1.V_Claims_DETAILS ORDER BY ClaimID;

-- Run as: USER2
SELECT * FROM USER1.V_Claims_SUMMARY ORDER BY Category;
